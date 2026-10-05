From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 8.28.0 -> 8.29.0
Date: Mon, 05 Oct 2026 12:48:10 +0000
Message-ID: <570504.patch.81fc2588ab2f@nixpkgs.nixlore.dev>
In-Reply-To: <570504@nixpkgs.nixlore.dev>
References: <570504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570504/commits/81fc2588ab2f59a0f6e9c52070ab0fb096dcdfcb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-5.6 Sol
(cherry picked from commit c1dee2b801253e97c88f82900d6a5cbecc48f7fe)
---
 .../guard-clang-only-warning-flags.patch      | 24 +++++++++++++++++++
 .../si/signal-desktop/libsignal-node.nix      |  8 +++----
 pkgs/by-name/si/signal-desktop/package.nix    | 10 ++++----
 .../replace-apple-emoji-with-noto-emoji.patch | 10 ++++----
 pkgs/by-name/si/signal-desktop/ringrtc.nix    |  6 ++---
 .../si/signal-desktop/webrtc-sources.json     |  8 +++----
 pkgs/by-name/si/signal-desktop/webrtc.nix     |  4 ++++
 7 files changed, 50 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch

diff --git a/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch b/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch
new file mode 100644
index 000000000000..6d78b56042b8
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch
@@ -0,0 +1,24 @@
+diff --git a/ringrtc/rffi/BUILD.gn b/ringrtc/rffi/BUILD.gn
+index 0419237ad109deb88a2d73afd3e7db72da51d05e..4bca6ecb323a10bbbc4cafa3660d6548660e23a5 100644
+--- a/ringrtc/rffi/BUILD.gn
++++ b/ringrtc/rffi/BUILD.gn
+@@ -25,11 +25,14 @@
+ config("ringrtc_rffi_config") {
+   include_dirs = [ ".." ]
+   defines = [ "ENABLE_RINGRTC" ]
+-  cflags = [
+-    "-Wmissing-prototypes",
+-    "--warning-suppression-mappings=" +
+-      rebase_path("suppression_mappings.txt", root_build_dir)
+-  ]
++  cflags = [ "-Wmissing-prototypes" ]
++
++  if (is_clang) {
++    cflags += [
++      "--warning-suppression-mappings=" +
++        rebase_path("suppression_mappings.txt", root_build_dir)
++    ]
++  }
+ }
+ 
+ if (is_android) {
diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
index dc2b57925a34..e343c0c04026 100644
--- a/pkgs/by-name/si/signal-desktop/libsignal-node.nix
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -15,23 +15,23 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-node";
-  version = "0.100.0";
+  version = "0.101.2";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ATK0wnTbT3b8lFAwXSm5j31LXywCh70iOTgUL6Pfd+Q=";
+    hash = "sha256-VlvuzKchc4BrD+PEtm6CJSOtXPYAYbB34fRtICPZQoc=";
   };
 
-  cargoHash = "sha256-OuJdAi2TbtpQlXSr7PpLuBqeHYx0l2ax5byoEZ5PGj8=";
+  cargoHash = "sha256-LJx0g6WOP0U/YcEKaH1VCzO8shb83MH3ZbFTOpDU2dU=";
 
   npmRoot = "node";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-npm-deps";
     inherit (finalAttrs) version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-MCiZpADREPVqqkaLh/lf3vIDQOOyGZ5oWZ/FxaZA+KQ=";
+    hash = "sha256-kecRAOGh+XvfjGTnHbF+kZ3MPsranDSEIU3bPP+UXwE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index ac75c1167b67..1bd355cd375b 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -47,13 +47,13 @@ let
   webrtc = callPackage ./webrtc.nix { };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  version = "8.28.0";
+  version = "8.29.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-zQQ5z9abHoVSYt9d/buN7G9gsG+JhaBW1xgcja98iZI=";
+    hash = "sha256-QwI3OzZc1octWZZ7G4SNlG1Ohi7w2BManPFFN5gTorQ=";
     # Emoji font files will be added in `postFetch` if `withAppleEmojis` is enabled. They
     # are fetched separately below.
     postFetch = ''
@@ -86,7 +86,7 @@ let
         pnpm config set fetch-timeout 300000
       '';
       fetcherVersion = 4;
-      hash = "sha256-vYMT1yBAZ+ABQN9KXfBX4j08i3xKw5BUfpG2kYqs8MY=";
+      hash = "sha256-tDyhLzyG5Vo00nH/WAdVABLFn+SZVPs/WRjqReNDIZM=";
     };
 
     strictDeps = true;
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpm config set fetch-timeout 300000
     '';
     fetcherVersion = 4;
-    hash = "sha256-vYMT1yBAZ+ABQN9KXfBX4j08i3xKw5BUfpG2kYqs8MY=";
+    hash = "sha256-tDyhLzyG5Vo00nH/WAdVABLFn+SZVPs/WRjqReNDIZM=";
   };
 
   env = {
@@ -201,7 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
     SIGNAL_ENV = "production";
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
-    SOURCE_DATE_EPOCH = 1790198139;
+    SOURCE_DATE_EPOCH = 1790889255;
   }
   // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
     # Test Node's legacy async-context implementation for the Rolldown
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
index 71e0b5bd0167..6e28651ce34d 100644
--- a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -55,18 +55,19 @@ index bb1464cd6..efbeca91e 100644
    vertical-align: top;
    letter-spacing: inherit;
    font-style: normal;
-@@ -25,15 +23,6 @@
+@@ -25,16 +23,9 @@
    color: hsl(from currentColor h s l / 100%);
  }
  
--.FunStaticEmoji__Text {
+ .FunStaticEmoji__Text {
 -  padding-top: 1px;
+   font-variant-emoji: emoji;
 -
 -  // Emoji font images are slightly higher than optical center
 -  @media (resolution >= 2x) {
 -    padding-top: 0.5px;
 -  }
--}
+ }
 -
  .FunStaticEmoji--Blot {
    display: inline-flex;
@@ -89,10 +90,11 @@ index bb1464cd6..efbeca91e 100644
    font-style: normal;
    color: hsl(from currentColor h s l / 100%);
  }
-@@ -169,26 +156,6 @@ $inline-emoji-container-name: inline-emoji;
+@@ -170,27 +157,7 @@ $inline-emoji-container-name: inline-emoji;
    // Inline-block so copying multiple emoji does not insert newlines around
    // each one in the clipboard plain-text serialization.
    display: inline-block;
+   font-variant-emoji: emoji;
 -
 -  // Emoji font images are slightly higher than optical center
 -  @container #{$inline-emoji-container-name} (width > 16px) {
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index 6ed3a4e08334..ea6e9848811c 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
-  version = "2.71.0";
+  version = "2.72.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "ringrtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MIDdQ23W+IozPoQpycI1xaBwgugCbRtP3HTZMdxUjBU=";
+    hash = "sha256-OXLC+5DH9WGsT0Ow6AWpJ56szqjVGHKg1e3/yfGWqh8=";
   };
 
-  cargoHash = "sha256-VqBm9szPsO6uIpjMSvjV5sWL+amF+lGdDLkOieT7diQ=";
+  cargoHash = "sha256-JRCU8cEVzkmLMjqBnKFmfrpkLcDuleZk9J8CRh8rVi4=";
 
   preConfigure = ''
     # Check for matching webrtc version
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
index 0c2bc8f670f2..5acb4705ee51 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc-sources.json
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -1,10 +1,10 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-nWgSnz6M0+SUGSd2mUnp43enRIVJ5EzmCBdQ0xFGn1k=",
+            "hash": "sha256-FGLXf19mX81NLbDKQk3MjFuZsOX4VwAIsG2heM590W8=",
             "owner": "signalapp",
             "repo": "webrtc",
-            "tag": "7871f"
+            "tag": "7871k"
         },
         "fetcher": "fetchFromGitHub"
     },
@@ -26,10 +26,10 @@
     },
     "src/ringrtc/opus/src": {
         "args": {
-            "hash": "sha256-VdJhdy9ZwWP0oxoz6OfjCpgYaEkrEH2Y78/TT2VNPYU=",
+            "hash": "sha256-ploFgxhd7SiA/o/d8cH8SuoX4PVDtlGPzHvh3UrYbcw=",
             "owner": "xiph",
             "repo": "opus",
-            "rev": "3da9f7a6db1c05c3996cb363a9d1931a978bf1be"
+            "rev": "212d66c20944d0a0db91132f826a27dd0d5edd5d"
         },
         "fetcher": "fetchFromGitHub"
     },
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 5c8d719a9190..f2e09deab4e7 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -97,6 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # --warning-suppression-mappings is a Clang-only option.
+    # https://github.com/signalapp/webrtc/pull/180
+    ./guard-clang-only-warning-flags.patch
+
     # clang++: error: unknown argument: '-fno-lifetime-dse'
     ./chromium-147-llvm-22.patch
 
