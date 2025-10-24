From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kf5gpgmepp: fix build with cmake 4
Date: Fri, 24 Oct 2025 13:59:47 +0000
Message-ID: <455245.patch.73c9f97beb62@nixpkgs.nixlore.dev>
In-Reply-To: <455245@nixpkgs.nixlore.dev>
References: <455245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455245/commits/73c9f97beb620f9162a1ce77348b568ecaf880fe
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kf5gpgmepp/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kf5gpgmepp/default.nix b/pkgs/development/libraries/kf5gpgmepp/default.nix
index 826a2f25f3c6..a2f8c0926817 100644
--- a/pkgs/development/libraries/kf5gpgmepp/default.nix
+++ b/pkgs/development/libraries/kf5gpgmepp/default.nix
@@ -9,7 +9,7 @@
   gpgme,
 }:
 
-mkDerivation {
+mkDerivation rec {
   pname = "kf5gpgmepp";
   version = "16.08.3";
 
@@ -19,6 +19,12 @@ mkDerivation {
     sha256 = "02ck2l3s8s7xh44blqaqnc5k49ccicdnzvhiwa67a3zgicz5i0vh";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)" \
+      --replace-fail "project(Gpgmepp)" "project(Gpgmepp VERSION ${version})"
+  '';
+
   buildInputs = [
     qtbase
     boost
