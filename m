From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-rounded: 4.20.1 -> 4.21.1
Date: Thu, 23 Jul 2026 16:34:19 +0000
Message-ID: <541376.r4766188785@nixpkgs.nixlore.dev>
In-Reply-To: <541376@nixpkgs.nixlore.dev>
References: <541376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541376#pullrequestreview-4766188785
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with the following patch on `aarch64-linux` and `x86_64-linux`:
```diff
diff --git a/pkgs/by-name/i3/i3/package.nix b/pkgs/by-name/i3/i3/package.nix
index dab8b208f809..b15dc3d70142 100644
--- a/pkgs/by-name/i3/i3/package.nix
+++ b/pkgs/by-name/i3/i3/package.nix
@@ -140,8 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = {
-      inherit (nixosTests) i3wm;
+    passthru.tests.i3wm = nixosTests.i3wm.extendNixOS {
+      module = {
+        # this allows using the same nixos test e.g. from `i3-rounded.passthru.tests`
+        services.xserver.windowManager.i3.package = finalAttrs.finalPackage;
+      };
     };
   };
 ```

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
