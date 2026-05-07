From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dragmap: fix build issues #516381
Date: Thu, 07 May 2026 10:00:17 +0000
Message-ID: <517616.patch.f8b6d8558fad@nixpkgs.nixlore.dev>
In-Reply-To: <517616@nixpkgs.nixlore.dev>
References: <517616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517616/commits/f8b6d8558fad463a0f0edcc6dc50c964715583b7
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also PR #517580.
Now compatible with latest boost and GCC.
---
 pkgs/by-name/dr/dragmap/cstdint.patch        | 13 +++++++++++++
 pkgs/by-name/dr/dragmap/getHostVersion.patch | 11 +++++++++++
 pkgs/by-name/dr/dragmap/package.nix          | 10 +++++++++-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/dr/dragmap/getHostVersion.patch

diff --git a/pkgs/by-name/dr/dragmap/cstdint.patch b/pkgs/by-name/dr/dragmap/cstdint.patch
index b9b0721173d7..6004510d2999 100644
--- a/pkgs/by-name/dr/dragmap/cstdint.patch
+++ b/pkgs/by-name/dr/dragmap/cstdint.patch
@@ -58,3 +58,16 @@ index eefb9ae..623a77f 100644
  class ReadGroupList {
  public:
    const std::string &getReadGroupName(const uint16_t idx) const {
+
+diff --git a/stubs/dragen/src/host/metrics/public/run_stats.hpp b/stubs/dragen/src/host/metrics/public/run_stats.hpp
+index 998fe4e..9561b0b 100644
+--- a/stubs/dragen/src/host/metrics/public/run_stats.hpp
++++ b/stubs/dragen/src/host/metrics/public/run_stats.hpp
+@@ -10,6 +10,7 @@
+ #include <string>
+ #include <vector>
+ #include <memory>
++#include <cstdint>
+ //
+ // RP: HA! HA! HA! That's what you get when you write code logging to cout all
+ // over the place!
diff --git a/pkgs/by-name/dr/dragmap/getHostVersion.patch b/pkgs/by-name/dr/dragmap/getHostVersion.patch
new file mode 100644
index 000000000000..ba769c9b09a3
--- /dev/null
+++ b/pkgs/by-name/dr/dragmap/getHostVersion.patch
@@ -0,0 +1,11 @@
+diff --git a/thirdparty/dragen/src/common/hash_generation/gen_hash_table.c b/thirdparty/dragen/src/common/hash_generation/gen_hash_table.c
+index cdca3df..5a55699 100644
+--- a/thirdparty/dragen/src/common/hash_generation/gen_hash_table.c
++++ b/thirdparty/dragen/src/common/hash_generation/gen_hash_table.c
+@@ -249,7 +249,7 @@ void setDefaultHashParams(hashTableConfig_t* defConfig, const char* destDir, Has
+     free(dir);
+   }
+
+-  defConfig->hostVersion = (char*)getHostVersion(0);
++  defConfig->hostVersion = (char*)getHostVersion();
+ }
diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
index 08d2654119a1..1c2898efb370 100644
--- a/pkgs/by-name/dr/dragmap/package.nix
+++ b/pkgs/by-name/dr/dragmap/package.nix
@@ -19,13 +19,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f1jsOErriS1I/iUS4CzJ3+Dz8SMUve/ccb3KaE+L7U8=";
   };
 
-  nativebuildInputs = [ boost ];
+  nativeBuildInputs = [ boost ];
   buildInputs = [
     gtest
     zlib
   ];
 
+  # Latest boost do not need system as a linking flag
+  postPatch = ''
+    sed -i 's/system filesystem/filesystem/' config.mk
+  '';
+
   patches = [
+    # getHostVersion use an empty parameter list. This is now an error for GC
+    ./getHostVersion.patch
+
     # pclose is called on a NULL value. This is no longer allowed since
     #  https://github.com/bminor/glibc/commit/64b1a44183a3094672ed304532bedb9acc707554
     ./stdio-pclose.patch
