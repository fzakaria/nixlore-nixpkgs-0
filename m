From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] joycond: unstable-2021-07-30 -> unstable-2026-03-02
Date: Thu, 29 Jan 2026 23:16:14 +0000
Message-ID: <485170.patch.aded58b8ef40@nixpkgs.nixlore.dev>
In-Reply-To: <485170@nixpkgs.nixlore.dev>
References: <485170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485170/commits/aded58b8ef40cf0e786bfbccde07e544164b3163
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joycond/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index 97a938012d4d..dc09c32a8c59 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -8,17 +8,18 @@
   udev,
   udevCheckHook,
   acl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "joycond";
-  version = "unstable-2021-07-30";
+  version = "0-unstable-2026-03-02";
 
   src = fetchFromGitHub {
     owner = "DanielOgorchock";
     repo = "joycond";
-    rev = "f9a66914622514c13997c2bf7ec20fa98e9dfc1d";
-    sha256 = "sha256-quw7yBHDDZk1+6uHthsfMCej7g5uP0nIAqzvI6436B8=";
+    rev = "0df025ac5dc284b1f31172b6b252321ba788c4de";
+    sha256 = "sha256-2rHSQFQvpNZWZJQenZxPEVkbUFQvhRz1Om1AnnIio4M=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +50,8 @@ stdenv.mkDerivation {
       "/bin/setfacl"  "${acl}/bin/setfacl"
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     homepage = "https://github.com/DanielOgorchock/joycond";
     description = "Userspace daemon to combine joy-cons from the hid-nintendo kernel driver";
