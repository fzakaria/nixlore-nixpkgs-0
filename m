From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbtop: fix build against CMake >= 4.0
Date: Mon, 06 Oct 2025 13:01:42 +0000
Message-ID: <449129.patch.e34f027c2178@nixpkgs.nixlore.dev>
In-Reply-To: <449129@nixpkgs.nixlore.dev>
References: <449129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449129/commits/e34f027c217826940a9895206eff2f761cfd0fea
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbtop/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/us/usbtop/package.nix b/pkgs/by-name/us/usbtop/package.nix
index 8b4bad511fa5..d169964184d1 100644
--- a/pkgs/by-name/us/usbtop/package.nix
+++ b/pkgs/by-name/us/usbtop/package.nix
@@ -18,6 +18,16 @@ stdenv.mkDerivation rec {
     sha256 = "0qbad0aq6j4jrh90l6a0akk71wdzhyzmy6q8wl138axyj2bp9kss";
   };
 
+  postPatch =
+    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/command/cmake_minimum_required.html)
+    # TODO: drop when https://github.com/aguinet/usbtop/pull/45 is merged
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'cmake_minimum_required(VERSION 2.8)' \
+          'cmake_minimum_required(VERSION 2.8...4.0)'
+    '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libpcap
