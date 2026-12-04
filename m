From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] herdr-desktop: 0.1.18 -> 0.1.20
Date: Fri, 04 Dec 2026 22:14:34 +0000
Message-ID: <597691.patch.9e7c155cdc25@nixpkgs.nixlore.dev>
In-Reply-To: <597691@nixpkgs.nixlore.dev>
References: <597691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597691/commits/9e7c155cdc2528e5919fd764aa793d84f34ad79a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/herdrdev/herdr-app/compare/v0.1.18...v0.1.20

Changelog: https://github.com/herdrdev/herdr-app/blob/v0.1.20/CHANGELOG.md

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.0
---
 pkgs/by-name/he/herdr-desktop/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index c482875c8986..7afef5be6a35 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -22,6 +22,7 @@
   dejavu_fonts,
   bash,
   curl,
+  coreutils,
   git,
   writableTmpDirAsHomeHook,
   xdg-utils,
@@ -40,7 +41,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.18";
+  version = "0.1.20";
 
   __structuredAttrs = true;
 
@@ -49,10 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-DZ1Fa0dvv+oFabF5aeTlg2BErtnhqPi65jU01IkeIic=";
+    hash = "sha256-8W9n2DqsIWNDKSKEl9UyW1g81nLw/O4UgGqODqffLk0=";
   };
 
-  cargoHash = "sha256-VvCvQEnkS1ocY6+kRukd4DTiYA99aSA6c4KZmphz24g=";
+  cargoHash = "sha256-ppyJ74xOUZKgyooWfIycTFKfdXcWMFebrvklCYjLw3I=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -177,6 +178,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
     # The tests put their scratch data in /var/tmp, which the sandbox lacks.
     export HERDR_TEST_TMPDIR=$TMPDIR
+
+    # The build filesystem rejects raw-byte filenames.
+    substituteInPlace src/links.rs \
+      --replace-fail 'crate::test_tmp().join(format!("herdr-link-non-utf8-' \
+        'std::path::Path::new("/dev/shm").join(format!("herdr-link-non-utf8-'
+
+    # The sandbox lacks a default od and does not support setting user xattrs.
+    substituteInPlace src/wsl/find-core.sh \
+      --replace-fail 'command -p od' '${lib.getExe' coreutils "od"}'
+    substituteInPlace src/wsl.rs \
+      --replace-fail 'assert_eq!(set, 0, "{}", std::io::Error::last_os_error());' \
+        'if set != 0 { assert_eq!(std::io::Error::last_os_error().raw_os_error(), Some(libc::EOPNOTSUPP)); }' \
+      --replace-fail 'assert_eq!(read, xattr.len() as isize, "{}", std::io::Error::last_os_error());' \
+        'if set == 0 { assert_eq!(read, xattr.len() as isize, "{}", std::io::Error::last_os_error());' \
+      --replace-fail 'assert_eq!(&copied, xattr);' 'assert_eq!(&copied, xattr); }'
+
     export VK_DRIVER_FILES=${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json
     export LD_LIBRARY_PATH=${lib.makeLibraryPath dlopenLibs}
     # The pixel tests also lay out text, and the sandbox has no fonts.
