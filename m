From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: override glew to disable EGL
Date: Thu, 11 Jun 2026 10:39:03 +0000
Message-ID: <530692.patch.3817d2eb2408@nixpkgs.nixlore.dev>
In-Reply-To: <530692@nixpkgs.nixlore.dev>
References: <530692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530692/commits/3817d2eb24080c7ff09c852442fe451b453b55ec
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index b4518e0a27b6..bc9d8f9bbde1 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -117,7 +117,9 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtmultimedia
     openal
-    glew
+    # RPCS3's X11 swap-interval path uses GLEW's GLXEW symbols, which
+    # are not provided in the default EGL-enabled GLEW build.
+    (glew.override { enableEGL = false; })
     vulkan-headers
     vulkan-loader
     libpng
