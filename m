From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iodash: fix build with cmake4
Date: Wed, 31 Dec 2025 18:28:59 +0000
Message-ID: <475690.patch.af93978187ce@nixpkgs.nixlore.dev>
In-Reply-To: <475690@nixpkgs.nixlore.dev>
References: <475690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475690/commits/af93978187ce10313a8ef71e5fe01fdf9b306d51
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iodash/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/io/iodash/package.nix b/pkgs/by-name/io/iodash/package.nix
index ba18acdb079c..cc2fa56e6687 100644
--- a/pkgs/by-name/io/iodash/package.nix
+++ b/pkgs/by-name/io/iodash/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation {
   # https://github.com/YukiWorkshop/IODash/pull/2
   patches = [ ./0001-Add-cmake-install-directives.patch ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
