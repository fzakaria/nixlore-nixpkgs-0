From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mlt: 7.38.0 -> 7.40.0, add new dep rnnoise
Date: Sat, 27 Jun 2026 06:28:55 +0000
Message-ID: <535923.patch.634bccc9b0b6@nixpkgs.nixlore.dev>
In-Reply-To: <535923@nixpkgs.nixlore.dev>
References: <535923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535923/commits/634bccc9b0b629261dbc74c41d8c6ead8fc260dc
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlt/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index 85216c588e67..4f9f8cb9d754 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -18,6 +18,7 @@
   makeWrapper,
   movit,
   opencv4,
+  rnnoise,
   rtaudio,
   rubberband,
   sox,
@@ -44,13 +45,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlt";
-  version = "7.38.0";
+  version = "7.40.0";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "mlt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tZWkgDffNZwJgfrFQNKfS+QzpcjaM0SEBbyxrVBqubc=";
+    hash = "sha256-rw1jnQJzbtpGsIe/AFMiy7k/3X0vkfkY3rG4E419aVM=";
     # The submodule contains glaxnimate code, since MLT uses internally some functions defined in glaxnimate.
     # Since glaxnimate is not available as a library upstream, we cannot remove for now this dependency on
     # submodules until upstream exports glaxnimate as a library: https://gitlab.com/mattbas/glaxnimate/-/issues/545
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libxml2
     movit
+    rnnoise
     rtaudio
     rubberband
     sox
