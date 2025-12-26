From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dash-mpd-cli: add mp4decrypt and MP4Box to wrapper $PATH
Date: Fri, 26 Dec 2025 03:21:47 +0000
Message-ID: <474235.patch.a64297234ad4@nixpkgs.nixlore.dev>
In-Reply-To: <474235@nixpkgs.nixlore.dev>
References: <474235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474235/commits/a64297234ad4b5289936016786c2386bdfcd5d99
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dash-mpd-cli defaults to using mp4decrypt from Bento4 for decrypting
streams, though it can also use Shaka Packager. Nixpkgs currently
patches dash-mpd-cli to default to using Shaka Packager and does not
include mp4decrypt in the binary wrapper's $PATH. Unfortunately some
streams may fail to decrypt with Shaka Packager. To better support the
--decryption-application option in dash-mpd-cli, add bento4 and gpac to
the binary wrapper's $PATH. Also drop the Shaka Packager patch to better
match the upstream behavior. MP4Box from GPAC is used for binary WebVTT
and MPEG-4 timed text (TX3G) subtitle conversion.
---
 pkgs/by-name/da/dash-mpd-cli/package.nix             | 12 ++++++------
 .../da/dash-mpd-cli/use-shaka-by-default.patch       | 12 ------------
 2 files changed, 6 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/da/dash-mpd-cli/use-shaka-by-default.patch

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index 9ff3679585b2..6417c19fefce 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -4,8 +4,10 @@
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
+  bento4,
   protobuf,
   ffmpeg,
+  gpac,
   libxslt,
   shaka-packager,
   nix-update-script,
@@ -31,10 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Q8+HTDdeaqDroBZ1AS+jDxf0yq20jZ+raRCh7gEJYn8=";
   };
 
-  patches = [
-    ./use-shaka-by-default.patch
-  ];
-
   cargoHash = "sha256-YnA/LTw9xCLSnNuFDXlsGzAiTdsst2uIDewuohkkgDU=";
 
   nativeBuildInputs = [
@@ -49,8 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/dash-mpd-cli \
       --prefix PATH : ${
         lib.makeBinPath [
-          (lib.getBin ffmpeg)
-          (lib.getBin libxslt)
+          bento4
+          ffmpeg
+          gpac
+          libxslt
           shaka-packager-wrapped
         ]
       }
diff --git a/pkgs/by-name/da/dash-mpd-cli/use-shaka-by-default.patch b/pkgs/by-name/da/dash-mpd-cli/use-shaka-by-default.patch
deleted file mode 100644
index 52619f7442cc..000000000000
--- a/pkgs/by-name/da/dash-mpd-cli/use-shaka-by-default.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/main.rs b/src/main.rs
-index f720d4c..a3c6c85 100644
---- a/src/main.rs
-+++ b/src/main.rs
-@@ -325,6 +325,7 @@ async fn main () -> Result<()> {
-              .value_name("APP")
-              .num_args(1)
-              .value_parser(["mp4decrypt", "shaka"])
-+             .default_value("shaka")
-              .help("Application to use to decrypt encrypted media streams (either mp4decrypt or shaka)."))
-         .arg(Arg::new("save-fragments")
-              .long("save-fragments")
