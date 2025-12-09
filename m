From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asmjit: 0-unstable-2025-02-12 -> 1.18-unstable-2025-11-03
Date: Tue, 09 Dec 2025 06:18:09 +0000
Message-ID: <469196.patch.ed1ecb9df4c5@nixpkgs.nixlore.dev>
In-Reply-To: <469196@nixpkgs.nixlore.dev>
References: <469196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469196/commits/ed1ecb9df4c55f1e2affe7eed3e23aace4c9267b
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index b00a9944c81d..007affbf0340 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -4,17 +4,18 @@
   cmake,
   ninja,
   lib,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2025-02-12";
+  version = "1.18-unstable-2025-11-03";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "029075b84bf0161a761beb63e6eda519a29020db";
-    hash = "sha256-/9F1rFNPwJUrVOVeK9sIA+Q7UrqQpQy8T6g4ywcoJc8=";
+    rev = "b56f4176cb9b0c0501da659ac54d4c5877862c7b";
+    hash = "sha256-fOYJak+DiGM3vazKwOffTGuqPuUi7p+I0phBmtfqzME=";
   };
 
   nativeBuildInputs = [
@@ -24,6 +25,8 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = with lib; {
     description = "Machine code generation for C++";
     longDescription = ''
