From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] eid-mw: remove meta `with lib;`
Date: Mon, 27 Oct 2025 22:09:28 +0000
Message-ID: <456307.patch.863d537b04f4@nixpkgs.nixlore.dev>
In-Reply-To: <456307@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307/commits/863d537b04f480a8b85a4b3edece7651272f611f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index 8e3c58dca6bf..1cf570ca6437 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -91,10 +91,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Belgian electronic identity card (eID) middleware";
     homepage = "https://eid.belgium.be/en";
-    license = licenses.lgpl3Only;
+    license = lib.licenses.lgpl3Only;
     longDescription = ''
       Allows user authentication and digital signatures with Belgian ID cards.
       Also requires a running pcscd service and compatible card reader.
@@ -117,8 +117,8 @@ stdenv.mkDerivation rec {
 
           firefox.override { pkcs11Modules = [ pkgs.eid-mw ]; }
     '';
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       bfortz
       chvp
     ];
