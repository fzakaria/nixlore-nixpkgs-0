From: "Katsumi Takeuchi" <contact@hibi.day>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blesh: move source fixes to patch files
Date: Wed, 10 Jun 2026 14:05:31 +0000
Message-ID: <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
In-Reply-To: <530376@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376/commits/946ec48ea11b539034d491045632cc6f834efec7
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/blesh/fix-cache-invalidation.patch       | 11 +++++++++++
 pkgs/by-name/bl/blesh/package.nix               | 17 +++++++++--------
 .../bl/blesh/skip-readonly-runtime-dir.patch    | 10 ++++++++++
 3 files changed, 30 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/bl/blesh/fix-cache-invalidation.patch
 create mode 100644 pkgs/by-name/bl/blesh/skip-readonly-runtime-dir.patch

diff --git a/pkgs/by-name/bl/blesh/fix-cache-invalidation.patch b/pkgs/by-name/bl/blesh/fix-cache-invalidation.patch
new file mode 100644
index 000000000000..1fa4803f3156
--- /dev/null
+++ b/pkgs/by-name/bl/blesh/fix-cache-invalidation.patch
@@ -0,0 +1,11 @@
+--- a/ble.pp
++++ b/ble.pp
+@@ -2063,7 +2063,7 @@
+     return 1
+   fi
+ 
+-  local ver=${BLE_VERSINFO[0]}.${BLE_VERSINFO[1]}
++  local ver=$BLE_VERSION
+   ble/base/.create-user-directory _ble_base_cache "$cache_dir/blesh/$ver"
+ }
+ function ble/base/initialize-cache-directory {
diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index 2c73550db045..ba69473aef0d 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -24,14 +24,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     gawk
   ];
 
-  # Fix the cache invalidation not working; see
-  # https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4641313131
-  postPatch = ''
-    substituteInPlace ble.pp \
-      --replace-fail \
-        'local ver=''${BLE_VERSINFO[0]}.''${BLE_VERSINFO[1]}' \
-        'local ver=$BLE_VERSION'
-  '';
+  patches = [
+    # Fix the cache invalidation not working; see
+    # https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4641313131
+    ./fix-cache-invalidation.patch
+    # ble.sh reaches a runtime-dir fallback under the install base when the
+    # others are unusable (always on WSL); see
+    # https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4686973408
+    ./skip-readonly-runtime-dir.patch
+  ];
 
   # ble.sh embeds the commit id, normally read from .git, which fetchFromGitHub omits.
   makeFlags = [
diff --git a/pkgs/by-name/bl/blesh/skip-readonly-runtime-dir.patch b/pkgs/by-name/bl/blesh/skip-readonly-runtime-dir.patch
new file mode 100644
index 000000000000..e03f56fc2646
--- /dev/null
+++ b/pkgs/by-name/bl/blesh/skip-readonly-runtime-dir.patch
@@ -0,0 +1,10 @@
+--- a/ble.pp
++++ b/ble.pp
+@@ -1934,6 +1934,7 @@
+ function ble/base/initialize-runtime-directory/.base {
+   local tmp_dir=$_ble_base/run
+   if [[ ! -d $tmp_dir ]]; then
++    [[ -w $_ble_base ]] || return 1
+     ble/bin/mkdir -p "$tmp_dir" || return 1
+     ble/bin/chmod a+rwxt "$tmp_dir" || return 1
+   fi
