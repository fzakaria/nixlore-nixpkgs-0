From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprice32: fix build with gcc15
Date: Wed, 01 Apr 2026 17:17:35 +0000
Message-ID: <505749.patch.9e88a54de241@nixpkgs.nixlore.dev>
In-Reply-To: <505749@nixpkgs.nixlore.dev>
References: <505749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505749/commits/9e88a54de24129a09ad38a29f903758a6a3ec164
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caprice32/cstdint.patch | 10 ++++++++++
 pkgs/by-name/ca/caprice32/package.nix   |  5 ++++-
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ca/caprice32/cstdint.patch

diff --git a/pkgs/by-name/ca/caprice32/cstdint.patch b/pkgs/by-name/ca/caprice32/cstdint.patch
new file mode 100644
index 000000000000..a056337f215c
--- /dev/null
+++ b/pkgs/by-name/ca/caprice32/cstdint.patch
@@ -0,0 +1,10 @@
+--- a/src/cartridge.cpp
++++ b/src/cartridge.cpp
+@@ -7,6 +7,7 @@
+ #include <cstring>
+ #include <algorithm>
+ #include <memory>
++#include <cstdint>
+ 
+ const uint32_t CARTRIDGE_NB_PAGES = 32;
+ const uint32_t CARTRIDGE_PAGE_SIZE = 16*1024;
diff --git a/pkgs/by-name/ca/caprice32/package.nix b/pkgs/by-name/ca/caprice32/package.nix
index 668082457ce1..a32ea67ac44a 100644
--- a/pkgs/by-name/ca/caprice32/package.nix
+++ b/pkgs/by-name/ca/caprice32/package.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  patches = [ ./string.patch ];
+  patches = [
+    ./string.patch
+    ./cstdint.patch
+  ];
 
   makeFlags = [
     "APP_PATH=${placeholder "out"}/share/caprice32"
