From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] jack-passthrough: remove
Date: Sun, 21 Sep 2025 09:36:46 +0000
Message-ID: <444918.patch.58baeb7bd16c@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/58baeb7bd16c8417bfb77e391f211617143dd8ba
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating fmt to anything after version 9 breaks this package and it seems
unmaintained upstream.
---
 pkgs/by-name/ja/jack-passthrough/package.nix | 48 --------------------
 1 file changed, 48 deletions(-)
 delete mode 100644 pkgs/by-name/ja/jack-passthrough/package.nix

diff --git a/pkgs/by-name/ja/jack-passthrough/package.nix b/pkgs/by-name/ja/jack-passthrough/package.nix
deleted file mode 100644
index 7ddef896944a..000000000000
--- a/pkgs/by-name/ja/jack-passthrough/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libjack2,
-  meson,
-  ninja,
-  fmt_9,
-}:
-
-stdenv.mkDerivation {
-  pname = "jack-passthrough";
-  version = "2021-9-25";
-
-  # https://github.com/guysherman/jack-passthrough
-  src = fetchFromGitHub {
-    owner = "guysherman";
-    repo = "jack-passthrough";
-    rev = "aad03b7c5ccc4a4dcb8fa38c49aa64cb9d628660";
-    hash = "sha256-9IsNaLW5dYAqiwe+vX0+D3oIKFP2TIfy1q1YaqmS6wE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-  buildInputs = [
-    fmt_9
-    libjack2
-  ];
-
-  meta = {
-    description = "Simple app to help with JACK apps that behave strangely";
-    longDescription = ''
-      Creates a JACK passthrough client with an arbitrary name and number of
-      ports. Common uses include tricking stubborn applications into creating
-      more ports than they normally would or to prevent them from
-      auto-connecting to certain things.
-    '';
-    # license unknown: https://github.com/guysherman/jack-passthrough/issues/2
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.PowerUser64 ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "jack-passthru";
-  };
-}
