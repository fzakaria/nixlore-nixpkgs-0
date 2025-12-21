From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2mod_cli: 1.3.3.1 -> 1.3.3
Date: Sun, 21 Dec 2025 23:15:43 +0000
Message-ID: <473111.patch.656dc460f548@nixpkgs.nixlore.dev>
In-Reply-To: <473111@nixpkgs.nixlore.dev>
References: <473111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473111/commits/656dc460f548746328a1d47164126b011e048476
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r2/r2mod_cli/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/r2/r2mod_cli/package.nix b/pkgs/by-name/r2/r2mod_cli/package.nix
index 49fba2aedb72..2c5bbc119f24 100644
--- a/pkgs/by-name/r2/r2mod_cli/package.nix
+++ b/pkgs/by-name/r2/r2mod_cli/package.nix
@@ -1,22 +1,22 @@
 {
-  fetchFromGitHub,
   bashInteractive,
   jq,
   makeWrapper,
   p7zip,
   lib,
   stdenv,
+  fetchzip,
 }:
 
 stdenv.mkDerivation rec {
   pname = "r2mod_cli";
-  version = "1.3.3.1";
+  version = "1.3.3";
 
-  src = fetchFromGitHub {
-    owner = "Foldex";
-    repo = "r2mod_cli";
-    rev = "v${version}";
-    sha256 = "sha256-Y9ZffztxfGYiUSphqwhe3rTbnJ/vmGGi1pLml+1tLP8=";
+  src = fetchzip {
+    url = "https://thunderstore.io/package/download/Foldex/r2mod_cli/${version}/";
+    hash = "sha256-J7ybNZa44/H+AjQ7L949I3iClXoDwinl/ITMK/QsTR0=";
+    extension = "zip";
+    stripRoot = false;
   };
 
   buildInputs = [ bashInteractive ];
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Risk of Rain 2 Mod Manager in Bash";
-    homepage = "https://github.com/foldex/r2mod_cli";
+    homepage = "https://thunderstore.io/package/Foldex/r2mod_cli";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.reedrw ];
     mainProgram = "r2mod";
