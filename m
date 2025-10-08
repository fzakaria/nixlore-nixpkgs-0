From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dfc: fix for CMake v4
Date: Wed, 08 Oct 2025 10:12:37 +0000
Message-ID: <449849.patch.01e1256074e8@nixpkgs.nixlore.dev>
In-Reply-To: <449849@nixpkgs.nixlore.dev>
References: <449849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449849/commits/01e1256074e8b8f95b7ead0b96bcdeb7ab4c9327
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/df/dfc/package.nix b/pkgs/by-name/df/dfc/package.nix
index 53cf879438b9..e7f82e23e77f 100644
--- a/pkgs/by-name/df/dfc/package.nix
+++ b/pkgs/by-name/df/dfc/package.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
     sha256 = "0m1fd7l85ckb7bq4c5c3g257bkjglm8gq7x42pkmpp87fkknc94n";
   };
 
+  # Fix for CMake v4
+  # ref. https://github.com/rolinh/dfc/pull/35
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.4)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     gettext
