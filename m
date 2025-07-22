From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdash: init at 0-unstable-2023-06-24
Date: Tue, 22 Jul 2025 19:15:39 +0000
Message-ID: <427542.patch.9c72a507de8e@nixpkgs.nixlore.dev>
In-Reply-To: <427542@nixpkgs.nixlore.dev>
References: <427542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427542/commits/9c72a507de8ea6e54e54aaea830b2a6b8fb67fad
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdash/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdash/package.nix

diff --git a/pkgs/by-name/gd/gdash/package.nix b/pkgs/by-name/gd/gdash/package.nix
new file mode 100644
index 000000000000..d844cbb45fbe
--- /dev/null
+++ b/pkgs/by-name/gd/gdash/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromBitbucket,
+  pkg-config,
+  glib,
+  gtk3,
+  SDL2_mixer,
+  SDL2_image,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gdash";
+  version = "0-unstable-2023-06-24";
+
+  src = fetchFromBitbucket {
+    owner = "czirkoszoltan";
+    repo = "gdash";
+    rev = "f980da7f4318f5296424720416911876bdb8d6bf";
+    hash = "sha256-tYUaWT9cHKgCeu7y0pjHaZ+z4jSr43lAq/jAVE3DSDg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    glib
+    gtk3
+    SDL2_mixer
+    SDL2_image
+  ];
+
+  env.NIX_CFLAGS_COMPILE = " -I${SDL2_image}/include/SDL2";
+
+  doCheck = true;
+
+  checkTarget = "check";
+
+  meta = {
+    description = "Maze-based puzzle video game, a clone of the original Boulder Dash";
+    homepage = "https://bitbucket.org/czirkoszoltan/gdash";
+    changelog = "https://bitbucket.org/czirkoszoltan/gdash/src/master/ChangeLog";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+    mainProgram = "gdash";
+    platforms = lib.platforms.all;
+    # Fails on darwin with:
+    # ld: symbol(s) not found for architecture x86_64
+    # clang++: error: linker command failed with exit code 1
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
