From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: LinkageError occurred while loading main class com.ubnt.ace.Launcher
Date: Sun, 03 May 2026 18:47:12 +0000
Message-ID: <516063.c4366897663@nixpkgs.nixlore.dev>
In-Reply-To: <516063@nixpkgs.nixlore.dev>
References: <516063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516063#issuecomment-4366897663
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could use `passthru` for this?

```patch
diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 1e6236e6d47c..ef43916a084d 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -41,7 +41,7 @@ in
     };
 
     services.unifi.jrePackage = lib.mkPackageOption pkgs "jdk" {
-      default = "jdk17_headless";
+      default = cfg.unifiPackage.passthru.jre;
       extraDescription = ''
         Check the UniFi controller release notes to ensure it is supported.
       '';
diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index e05dd5ce4ecc..6ba29b1069ae 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -6,6 +6,7 @@
   nixosTests,
   systemd,
   autoPatchelfHook,
+  jdk25_headless,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -37,6 +38,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests = { inherit (nixosTests) unifi; };
+  passthru.jre = jdk25_headless;
 
   meta = {
     homepage = "https://www.ui.com";
```
cc @globin - whaddya think?
