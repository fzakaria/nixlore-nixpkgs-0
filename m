From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bonzomatic: fix build with cmake4
Date: Wed, 31 Dec 2025 13:01:34 +0000
Message-ID: <475595.patch.a3a8bafe2f65@nixpkgs.nixlore.dev>
In-Reply-To: <475595@nixpkgs.nixlore.dev>
References: <475595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475595/commits/a3a8bafe2f656da8f0469dfd0fcc4ee74b5f5dc4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonzomatic/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index 7a7e4747e67e..ec3024b8cf8f 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-hwK3C+p1hRwnuY2/vBrA0QsJGIcJatqq+U5/hzVCXEg=";
   };
 
+  postPatch = ''
+    substituteInPlace {,external/glfw/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     makeWrapper
