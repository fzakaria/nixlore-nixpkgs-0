From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opus: remove (duplicate of libopus)
Date: Mon, 06 Jul 2026 05:49:52 +0000
Message-ID: <538878.patch.6e54da975a87@nixpkgs.nixlore.dev>
In-Reply-To: <538878@nixpkgs.nixlore.dev>
References: <538878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538878/commits/6e54da975a876abac2d2b288d90aae546ac2cf01
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix |  4 +--
 pkgs/by-name/op/opus/package.nix        | 40 -------------------------
 pkgs/by-name/se/sendspin-go/package.nix |  4 +--
 3 files changed, 4 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/op/opus/package.nix

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 906a3f885b5e..13c4cfbf6812 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -4,7 +4,7 @@
   pkg-config,
   alsa-lib,
   cmake,
-  opus,
+  libopus,
   lib,
   stdenv,
 }:
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-CDU9ajRleP/Hr/9DA+8rr+uzv8V3xR9Ki1qtBHhYSpc=";
 
   buildInputs = [
-    opus
+    libopus
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
diff --git a/pkgs/by-name/op/opus/package.nix b/pkgs/by-name/op/opus/package.nix
deleted file mode 100644
index fdfe0cf2640a..000000000000
--- a/pkgs/by-name/op/opus/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opus";
-  version = "1.5.2";
-
-  src = fetchFromGitHub {
-    owner = "xiph";
-    repo = "opus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-M1G7ypcfs7nJmXgkyoG96jT/CkgN5BOzy+DGO4LVCvA=";
-  };
-
-  __structuredAttrs = true;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    meson
-    ninja
-  ];
-
-  meta = {
-    description = "Modern audio compression for the internet";
-    homepage = "https://github.com/xiph/opus";
-    changelog = "https://github.com/xiph/opus/blob/${finalAttrs.src.rev}/NEWS";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "opus";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/se/sendspin-go/package.nix b/pkgs/by-name/se/sendspin-go/package.nix
index f3259aed8a85..4fcbeaa97709 100644
--- a/pkgs/by-name/se/sendspin-go/package.nix
+++ b/pkgs/by-name/se/sendspin-go/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   ffmpeg,
   libogg,
-  opus,
+  libopus,
   opusfile,
   pkg-config,
 }:
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     alsa-lib
     libogg
-    opus
+    libopus
     opusfile
     ffmpeg
   ];
