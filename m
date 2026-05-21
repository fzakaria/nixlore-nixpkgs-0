From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl: fix build with gcc 15
Date: Thu, 21 May 2026 23:19:12 +0000
Message-ID: <522833.patch.33d118cdba75@nixpkgs.nixlore.dev>
In-Reply-To: <522833@nixpkgs.nixlore.dev>
References: <522833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522833/commits/33d118cdba75d3b24482c2b5bc8dd279c1f98b31
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/owl/package.nix b/pkgs/by-name/ow/owl/package.nix
index 25d0e251ae5a..a71b8bc050b3 100644
--- a/pkgs/by-name/ow/owl/package.nix
+++ b/pkgs/by-name/ow/owl/package.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation {
       --replace-fail "cmake_minimum_required(VERSION 2.8.8)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace googletest/{googlemock,googletest}/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
+
+    # https://gcc.gnu.org/gcc-15/porting_to.html#header-dep-changes
+    sed -e '1i #include <cstdint>' -i googletest/googletest/src/gtest-death-test.cc
   '';
 
   meta = {
