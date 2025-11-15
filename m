From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kallisto: fix failing build
Date: Sat, 15 Nov 2025 11:37:48 +0000
Message-ID: <461888.patch.b7fe69eefaf8@nixpkgs.nixlore.dev>
In-Reply-To: <461888@nixpkgs.nixlore.dev>
References: <461888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461888/commits/b7fe69eefaf8e3fa7e53ebca56cf78db82ab9986
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom <github@thunze.de>
---
 pkgs/by-name/ka/kallisto/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ka/kallisto/package.nix b/pkgs/by-name/ka/kallisto/package.nix
index 1a252345512e..a773fc881103 100644
--- a/pkgs/by-name/ka/kallisto/package.nix
+++ b/pkgs/by-name/ka/kallisto/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-hfdeztEyHvuOnLS71oSv8sPqFe2UCX5KlANqrT/Gfx8=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt ext/bifrost/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     autoconf
     cmake
