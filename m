From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-chromium: init at 156.0.8078.4
Date: Fri, 11 Dec 2026 06:12:28 +0000
Message-ID: <572572.c7611870862@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572#issuecomment-7611870862
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, thanks for explaining. The CfT bundle ID requirement is a good reason. Let's go with the passthru. Here's roughly what I have in mind for `pkgs/development/web/playwright/chromium.nix`:

```diff
-  # Playwright expects different directory names for different architectures:
-  # - linux-x64 expects: chrome-linux64
-  # - linux-arm64 expects: chrome-linux-arm64
-  chromeDir =
-    {
-      x86_64-linux = "chrome-linux64";
-      aarch64-linux = "chrome-linux-arm64";
-    }
-    .${system} or throwSystem;
+  # Path of the browser executable relative to the component root.
+  # Playwright expects these directory names per platform.
+  executables = {
+    x86_64-linux = "chrome-linux64/chrome";
+    aarch64-linux = "chrome-linux-arm64/chrome";
+    aarch64-darwin = "chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing";
+  };
+  executable = executables.${system} or throwSystem;
+  chromeDir = builtins.dirOf executable;

-  chromium-linux = stdenv.mkDerivation {
+  chromium-linux = stdenv.mkDerivation (finalAttrs: {
     name = "playwright-chromium";
@@
       ln -s -t "$out/${chromeDir}" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
     '';
-  };
+
+    passthru.executablePath = "${finalAttrs.finalPackage}/${executable}";
+  });
   chromium-darwin = fetchzip {
     inherit (download) url stripRoot;
+    passthru.executablePath = "${chromium-darwin}/${executable}";
```

You'd then use `${playwright-driver.components.chromium.executablePath}` directly. I checked that it evaluates on all three systems, runs on aarch64-darwin (`Google Chrome for Testing 156.0.8078.4`), and doesn't change any derivation hashes.

Could you open a new PR with this change? Then we can close this one. Please leave license metadata out of it, since marking the component unfree would affect all `playwright-driver.browsers` users.
