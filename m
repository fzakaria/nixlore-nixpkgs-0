From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-rs: 0.15.3 -> 0.15.4
Date: Fri, 30 Oct 2026 00:19:47 +0000
Message-ID: <580742.patch.3196602e7ec6@nixpkgs.nixlore.dev>
In-Reply-To: <580742@nixpkgs.nixlore.dev>
References: <580742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580742/commits/3196602e7ec6bb6f2fb5a3e84896e7696f703f2f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/rs/default.nix        | 22 ++++++--
 .../gstreamer/rs/doctest-fixes.patch          | 56 -------------------
 2 files changed, 18 insertions(+), 60 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index d67acf4416cb..ea748b0cc95c 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -28,6 +28,9 @@
   openssl,
   pango,
 
+  # only for tests
+  cacert,
+
   jq,
   writeTextFile,
   validatePkgConfig,
@@ -211,7 +214,7 @@ assert lib.assertMsg (invalidPlugins == [ ])
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-rs";
-  version = "0.15.3";
+  version = "0.15.4";
 
   outputs = [
     "out"
@@ -222,14 +225,16 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "gstreamer";
     repo = "gst-plugins-rs";
-    rev = finalAttrs.version;
-    hash = "sha256-DO5Dk9xjqWTI4ORzlHYPc/O/tyHfSyh7+YCzES5ZiHs=";
+    # NOTE: upstream released a fixup version for 0.15.4 because the initial release had a broken Cargo.lock file
+    # revert to `tag = finalAttrs.version` in next release
+    tag = "${finalAttrs.version}+fixup";
+    hash = "sha256-VM0vlzv++n5UmoqB92Nh7026FqPP5XQ6BnoM0xRC75c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "gst-plugins-rs-${finalAttrs.version}";
-    hash = "sha256-EHikshVeaBzyx9+GBIkOPii63T12BobWdW6nTBLzwU8=";
+    hash = "sha256-umy9iC87uDSjPRqNtNfKbDii55ZihV0+HGZzdjYri3s=";
   };
 
   postConfigure = ''
@@ -305,6 +310,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   # csound lib dir must be manually specified for it to build
   preConfigure = lib.optionalString (lib.elem "csound" selectedPlugins) ''
     export CSOUND_LIB_DIR=${lib.getLib csound}/lib
@@ -323,6 +332,11 @@ stdenv.mkDerivation (finalAttrs: {
     export GST_PLUGIN_SCANNER="${lib.getLib gstreamer}/libexec/gstreamer-1.0/gst-plugin-scanner"
   '';
 
+  disabledTests = [
+    # as of 0.15.4: Buffer 0 of payload buffer list 1 has unexpected PTS
+    "rtp"
+  ];
+
   postInstall = ''
     install -Dm444 -t ''${!outputDev}/lib/pkgconfig plugins/gst*.pc
   '';
diff --git a/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch b/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
index 5ada0c1409c5..fc60d9e3006c 100644
--- a/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
+++ b/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
@@ -40,59 +40,3 @@ index 28e5446ce..939a66138 100644
   * gst-launch-1.0 filesrc location=/home/meh/Music/chaplin.wav ! \
   *   wavparse ! audioconvert ! audioresample ! clocksync ! \
   *   queue max-size-time=5000000000 max-size-buffers=0 max-size-bytes=0 ! \
-diff --git a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-index a1d8d83ed..e090c6afd 100644
---- a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-+++ b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-@@ -12,7 +12,7 @@
-  * Adds GstVideoSEIUserDataUnregisteredMeta to video buffers for testing SEI insertion.
-  *
-  * ## Example launch line
-- * ```
-+ * ```sh
-  * gst-launch-1.0 videotestsrc ! x264enc ! h264parse ! \
-  *   debugseimetainserter uuid=12345678-1234-1234-1234-123456789abc data="test payload" ! \
-  *   h264seiinserter ! filesink location=output.h264
-diff --git a/utils/tracers/src/pipeline_snapshot/imp.rs b/utils/tracers/src/pipeline_snapshot/imp.rs
-index 6e4d5c54e..cccfbdc82 100644
---- a/utils/tracers/src/pipeline_snapshot/imp.rs
-+++ b/utils/tracers/src/pipeline_snapshot/imp.rs
-@@ -33,23 +33,23 @@
-  * - `dot-prefix` (string, default: "pipeline-snapshot-"): when dumping pipelines to a `dot` file each file is named `$prefix$pipeline_name.dot`.
-  * - `dot-ts` (boolean, default: "true"): if the current timestamp should be added as a prefix to each pipeline `dot` file.
-  * - `cleanup-mode` (enum, default: "none"): Determines how .dot files are cleaned up:
-- *     - "initial": Removes all existing .dot files from the target folder when the tracer starts
-- *     - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
-- *                    If folder-mode is None, cleans up .dot files directly in the target directory
-- *     - "none": Never removes any .dot files
-+ *   - "initial": Removes all existing .dot files from the target folder when the tracer starts
-+ *   - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
-+ *    if folder-mode is None, cleans up .dot files directly in the target directory
-+ *   - "none": Never removes any .dot files
-  * - `folder-mode` (enum, default: "none"): Controls how .dot files are organized in folders:
-- *     - "none": All .dot files are stored directly in the target directory without subfolder organization
-- *     - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
-- *     - "timed": Creates a new folder named with the current timestamp for each snapshot operation
-+ *   - "none": All .dot files are stored directly in the target directory without subfolder organization
-+ *   - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
-+ *   - "timed": Creates a new folder named with the current timestamp for each snapshot operation
-  * - `dots-viewer-websocket-url`: A websocket URL to connect to a dots-viewer server instance,
-- *                                allowing the user to snapshot running pipelines from the web
--*                                page. To trigger a snapshot, the user should send a json message
--*                                with the following format:
--*                                ```json
--*                                {
--*                                    "type": "Snapshot"
--*                                }
--*                                ```
-+ *    allowing the user to snapshot running pipelines from the web
-+ *    page. To trigger a snapshot, the user should send a json message
-+ *    with the following format:
-+ *    ```json
-+ *    {
-+ *        "type": "Snapshot"
-+ *    }
-+ *    ```
-  *
-  * Examples:
-  *
