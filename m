From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libccd: fix for CMake v4
Date: Sat, 20 Sep 2025 14:48:07 +0000
Message-ID: <444660.patch.0007e799fb90@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/0007e799fb900453aef0d8e48b18bbe681de6c0d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libccd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libccd/package.nix b/pkgs/by-name/li/libccd/package.nix
index 8040dd7adcd6..7e5263de362d 100644
--- a/pkgs/by-name/li/libccd/package.nix
+++ b/pkgs/by-name/li/libccd/package.nix
@@ -26,6 +26,14 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # fix for CMake v4
+  # ref https://github.com/danfis/libccd/pull/82, not merged yet
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.11)" \
+      "cmake_minimum_required(VERSION 3.12)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
