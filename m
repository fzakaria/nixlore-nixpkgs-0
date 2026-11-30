From: "Michael Banucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add libxcb for the X11 clipboard fallback
Date: Mon, 30 Nov 2026 09:33:04 +0000
Message-ID: <595482.patch.0c15bf0cb7c0@nixpkgs.nixlore.dev>
In-Reply-To: <595482@nixpkgs.nixlore.dev>
References: <595482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595482/commits/0c15bf0cb7c0cbf8d5bbf537e38b25060abb650e
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4035d8dd9882..d574fb972118 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -5,6 +5,7 @@
   darwin,
   fetchFromGitHub,
   installShellFiles,
+  libxcb,
   makeBinaryWrapper,
   models-dev,
   nodejs,
@@ -187,6 +188,10 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           stdenv.cc.cc
           wayland
+          # OpenTUI dlopens libxcb for its X11 clipboard fallback when the
+          # Wayland compositor does not expose a data-control protocol
+          # (e.g. GNOME/Mutter).
+          libxcb
         ]
       })
     ''}
