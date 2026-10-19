From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] spirv-llvm-translator: distinguish sources, remove todo
Date: Mon, 19 Oct 2026 12:33:06 +0000
Message-ID: <575982.patch.08b0e3ef617b@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982/commits/08b0e3ef617b3768626171de32c569a6335f8dc8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 109a0e35204a..ab39cc9c692e 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -55,14 +55,12 @@ stdenv.mkDerivation {
   inherit (branch) version;
 
   src = fetchFromGitHub {
+    name = "spirv-llvm-translator-${branch.rev}-source";
     owner = "KhronosGroup";
     repo = "SPIRV-LLVM-Translator";
     inherit (branch) rev hash;
   };
 
-  # TODO: Remove.
-  patches = [ ];
-
   nativeBuildInputs = [
     pkg-config
     cmake
