From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 28 Nov 2026 02:56:10 +0000
Message-ID: <582335.c7232688662@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-7232688662
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128025610.oCC_HdMd1nBnS0-6Q84Qhj1XmK5ox0o9lYHHkcYyrd8@z>

Context for the inline suggestions on `unwrapped.nix` above:

- **No `unwrapped` rebuilds on browser overrides:** Reading `T3CODE_BROWSER_PATH` at runtime (matching how `package.nix` already wires `T3CODE_CLOUDFLARED_PATH` and `T3CODE_RESOURCE_MONITOR_PATH`) lets users swap `browser` (e.g. `chromium` vs `playwright-driver.components.chromium-headless-shell`) or disable it (`enableBrowser = false` on minimal headless hosts) by only rebuilding the wrapper, not the full Node/pnpm build.
- **Cleaner split with #555814:** Keeping `unwrapped.nix` browser-agnostic lets `t3code-cli` and `t3code-desktop` share the same cached `unwrapped` derivation even if they end up with different browser defaults.
- **Test coverage:** Moving `passthru.browser` and `passthru.tests.browser` to `package.nix` ensures the NixOS VM test exercises the wrapped `t3code` binary with the env vars applied.

Companion diff for `pkgs/by-name/t3/t3code/package.nix` (not in this PR's diff yet so it couldn't be attached as an inline suggestion):

```diff
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   callPackage,
   symlinkJoin,
   makeBinaryWrapper,
+  chromium,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -26,11 +28,23 @@
   enableOpencode ? false,
   opencode,
   enableResourceMonitor ? true,
+  enableBrowser ? lib.elem stdenv.hostPlatform.system [
+    "x86_64-linux"
+    "aarch64-linux"
+  ],
+  browser ? chromium,
   t3code-unwrapped ? callPackage ./unwrapped.nix { },
   t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
 }:
 
 let
+  browserExe = lib.getExe browser;
+  # Chromium's `lib.getExe` is a wrapper script; AppArmor needs the canonical ELF.
+  browserAppArmorPath =
+    if browser ? browser then
+      "${browser.browser}/libexec/chromium/chromium"
+    else
+      browserExe;
+
   runtimePackages =
     lib.optionals enableAzureDevOps [
       (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
@@ -62,10 +76,18 @@ let
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
+    ]
+    ++ lib.optionals (enableBrowser && browser != null) [
+      "--set-default"
+      "T3CODE_BROWSER_PATH"
+      browserExe
+      "--set-default"
+      "T3CODE_BROWSER_APPARMOR_PATH"
+      browserAppArmorPath
     ];
 
 in
-symlinkJoin {
+symlinkJoin (finalAttrs: {
   pname = "t3code";
   inherit (t3code-unwrapped) version;
   __structuredAttrs = true;
@@ -85,7 +107,14 @@ symlinkJoin {
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
-  // t3code-unwrapped.passthru;
+  // t3code-unwrapped.passthru
+  // lib.optionalAttrs (enableBrowser && browser != null) {
+    inherit browser;
+    tests.browser = callPackage ./browser-test.nix {
+      inherit browser;
+      t3code = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     # Manually inherit so that pos works
@@ -100,4 +129,4 @@ symlinkJoin {
       platforms
       ;
   };
-}
+})
```

Note: `T3CODE_BROWSER_APPARMOR_PATH` is only needed because nixpkgs `chromium`'s `lib.getExe` is a shell wrapper while AppArmor attaches to `${chromium.browser}/libexec/chromium/chromium`; direct ELF binaries fall back to `browserExe` automatically.
