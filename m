From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurelia: init at 0.5.7
Date: Tue, 08 Dec 2026 21:19:21 +0000
Message-ID: <593374.c7531586504@nixpkgs.nixlore.dev>
In-Reply-To: <593374@nixpkgs.nixlore.dev>
References: <593374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593374#issuecomment-7531586504
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For darwin I had to do those changes:

```diff
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -7,6 +7,7 @@
   dbus,
   nix-update-script,
   pkg-config,
+  stdenv,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   xz,
@@ -40,6 +41,14 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Tests start HTTP servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Calls /usr/bin/plutil, which isn't available in the sandbox
+    "--skip=launch::stages::resolve_components::tests::app_bundle::native_runner_reads_binary_info_plists"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
```

aarch64-linux seems to have a few flaky racy tests, if they fail on hydra we probably should skip those, but it should be fine for now.
