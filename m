From: "baptiste0928" <baptiste0928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.41.0 -> 0.41.1
Date: Mon, 02 Nov 2026 09:05:07 +0000
Message-ID: <582131.c6573205208@nixpkgs.nixlore.dev>
In-Reply-To: <582131@nixpkgs.nixlore.dev>
References: <582131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582131#issuecomment-6573205208
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing because they try to run `sw_vers -productVersion` to get the macOS version, which isn't in the build sandbox path. This fixes it:

```diff
diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index feb67f115b5c..3e5b5a871df0 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -8,6 +8,7 @@
   pnpm_11,
   pnpmConfigHook,
   coreutils,
+  darwin,
   geist-font,
   nix-update-script,
   which,
@@ -52,7 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
-  ];
+  ]
+  # `install` probes the macOS version with `sw_vers`.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
 
   # Some tests use a shared state that makes them flaky when run concurrently.
   dontUseCargoParallelTests = true;
```
