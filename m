From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor-profiles: enable strictDeps
Date: Sun, 18 Jan 2026 23:06:28 +0000
Message-ID: <481459.patch.b8bf9c314d94@nixpkgs.nixlore.dev>
In-Reply-To: <481459@nixpkgs.nixlore.dev>
References: <481459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481459/commits/b8bf9c314d94b9a9024f248bd130f6dbb6dba4ec
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-profiles/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apparmor-profiles/package.nix b/pkgs/by-name/ap/apparmor-profiles/package.nix
index 384249b8ac93..db3c21009b4c 100644
--- a/pkgs/by-name/ap/apparmor-profiles/package.nix
+++ b/pkgs/by-name/ap/apparmor-profiles/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   checkTarget = "check";
 
-  checkInputs = [
+  nativeCheckInputs = [
     apparmor-parser
     apparmor-utils
   ];
@@ -34,6 +34,7 @@ stdenv.mkDerivation {
   '';
 
   doCheck = true;
+  strictDeps = true;
 
   meta = libapparmor.meta // {
     description = "Mandatory access control system - profiles";
