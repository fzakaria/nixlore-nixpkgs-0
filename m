From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cups-zj-58: fix CMake compatibility
Date: Thu, 16 Oct 2025 21:13:36 +0000
Message-ID: <452734.patch.a7d34dcaa916@nixpkgs.nixlore.dev>
In-Reply-To: <452734@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734/commits/a7d34dcaa91602ba9d663f7b90c27f4d68f4ed9d
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-zj-58/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
index 488a8faab6fe..24ec666f92fd 100644
--- a/pkgs/by-name/cu/cups-zj-58/package.nix
+++ b/pkgs/by-name/cu/cups-zj-58/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ cups ];
 
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+    --replace-fail "cmake_minimum_required ( VERSION 3.0 )" "cmake_minimum_required ( VERSION 3.10 )"
+  '';
+
   installPhase = ''
     install -D ppd/zj80.ppd $out/share/cups/model/zjiang/zj80.ppd
     install -D ppd/zj58.ppd $out/share/cups/model/zjiang/zj58.ppd
