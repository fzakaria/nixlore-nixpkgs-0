From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: 127 -> 128
Date: Sat, 07 Nov 2026 18:07:58 +0000
Message-ID: <584614.patch.85fd76071a8f@nixpkgs.nixlore.dev>
In-Reply-To: <584614@nixpkgs.nixlore.dev>
References: <584614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584614/commits/85fd76071a8f97bf0ba27a4d5488a3a79e793c41
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 381463f368af..9b58cfc73b9b 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "polkit";
-  version = "127";
+  version = "128";
 
   disallowedReferences = lib.optional useConsoleKit systemdLibs;
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "polkit-org";
     repo = "polkit";
     rev = finalAttrs.version;
-    hash = "sha256-YTugETy0rqu/bv53jV1UeGqSK79bRXR52EJNcTblvzo=";
+    hash = "sha256-v9Um2o9/JQQ1LBa/1mtCoiZS3fv8Dif9mdVSwK22EKE=";
   };
 
   patches = [
@@ -169,9 +169,6 @@ stdenv.mkDerivation (finalAttrs: {
     # call through $PATH, but that might have security implications.
     substituteInPlace src/polkitagent/polkitagentsession.c \
       --replace-fail 'PACKAGE_PREFIX "/lib/polkit-1/'   '"${setuid}/'
-    substituteInPlace test/data/etc/polkit-1/rules.d/10-testing.rules \
-      --replace-fail /bin/true ${coreutils}/bin/true \
-      --replace-fail /bin/false ${coreutils}/bin/false
   '';
 
   postInstall = ''
