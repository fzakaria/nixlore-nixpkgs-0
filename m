From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeekboard: fix build with rust 1.98
Date: Fri, 23 Oct 2026 13:24:11 +0000
Message-ID: <577859.patch.d21b4c7784fb@nixpkgs.nixlore.dev>
In-Reply-To: <577859@nixpkgs.nixlore.dev>
References: <577859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577859/commits/d21b4c7784fb844aeabb2da2ce0bf98f2a75c3a7
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squeekboard/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sq/squeekboard/package.nix b/pkgs/by-name/sq/squeekboard/package.nix
index a6fb195a3210..57b73ca6d14c 100644
--- a/pkgs/by-name/sq/squeekboard/package.nix
+++ b/pkgs/by-name/sq/squeekboard/package.nix
@@ -20,6 +20,7 @@
   feedbackd,
   wrapGAppsHook3,
   nixosTests,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,6 +36,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-UsUr4UnYNo2ybEdNyOD/IiafEZ1YJFwRQ3CVy76X2H0=";
   };
 
+  patches = [
+    # Match libc's close() signature, rejected by rustc's invalid_runtime_symbol_definitions lint since 1.98
+    # https://gitlab.gnome.org/World/Phosh/squeekboard/-/merge_requests/714
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/82c754a92807ffa851defd59dea99bee652a2b2b.patch";
+      hash = "sha256-JmAWpNRkLL08LiDTHHV7le9mrzzBqipDaEhgq772m+M=";
+    })
+  ];
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     hash = "sha256-3K1heokPYxYbiAGha9TrrjQXguzGv/djIB4eWa8dVjg=";
