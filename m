From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdesvn: fix minimum cmake version policy
Date: Thu, 12 Mar 2026 17:06:26 +0000
Message-ID: <499315.patch.a318b27cd0ac@nixpkgs.nixlore.dev>
In-Reply-To: <499315@nixpkgs.nixlore.dev>
References: <499315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499315/commits/a318b27cd0ac0152ff27be3d0fa51997028d26ed
X-GitHub-Login: MiniHarinn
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
