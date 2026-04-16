From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] kdesvn: fix minimum cmake version policy
Date: Thu, 16 Apr 2026 08:19:59 +0000
Message-ID: <510525.patch.2acd0546c4f7@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/2acd0546c4f76ab608af8586aa585b242f662da4
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdesvn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kd/kdesvn/package.nix b/pkgs/by-name/kd/kdesvn/package.nix
index 42a38cb7508f..eba7462c7c7a 100644
--- a/pkgs/by-name/kd/kdesvn/package.nix
+++ b/pkgs/by-name/kd/kdesvn/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation {
     hash = "sha256-IaERXT648v2nTW89V6gpf7Dt95GJd92QmC50de+Knq8=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   cmakeFlags = [
     "-DSUBVERSION_INSTALL_PATH=${lib.getDev subversion}"
   ];
