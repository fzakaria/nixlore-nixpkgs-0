From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xemu: only fetch necessary subprojects
Date: Sun, 07 Sep 2025 10:58:42 +0000
Message-ID: <440881.patch.aa84a15adfd8@nixpkgs.nixlore.dev>
In-Reply-To: <440881@nixpkgs.nixlore.dev>
References: <440881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440881/commits/aa84a15adfd82666f49af28c37b8f36228f569fd
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/xe/xemu/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 5ade5c516c72..58557479d259 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -4,6 +4,7 @@
   SDL2_image,
   fetchFromGitHub,
   gettext,
+  git,
   glib,
   gtk3,
   cmake,
@@ -37,15 +38,18 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xemu-project";
     repo = "xemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t2hMuRiwgFjqOIfEF+QSQPHa2iDjkDUA1KBzyAieY9k=";
-    fetchSubmodules = true;
+    hash = "sha256-xx3f4khNV4CwtM9R2NQ2usDc/ScGEaZ3EbyDv1jaHtQ=";
 
+    nativeBuildInputs = [
+      git
+      meson
+    ];
     # also fetch required git submodules
     postFetch = ''
       cd "$out"
       export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
 
-      ${lib.getExe meson} subprojects download \
+      meson subprojects download \
         SPIRV-Reflect VulkanMemoryAllocator berkeley-softfloat-3 berkeley-testfloat-3 genconfig glslang imgui \
         implot json keycodemapdb nv2a_vsh_cpu tomlplusplus volk xxhash || true
       find subprojects -type d -name .git -prune -execdir rm -r {} +
