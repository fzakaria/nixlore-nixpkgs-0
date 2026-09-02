From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: 0.20.4 -> 0.22.2
Date: Wed, 02 Sep 2026 19:04:42 +0000
Message-ID: <559245.patch.85d36d5a63f4@nixpkgs.nixlore.dev>
In-Reply-To: <559245@nixpkgs.nixlore.dev>
References: <559245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559245/commits/85d36d5a63f4fe0e32c9ccf763a3278bcfe71740
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.22 hardcodes the build-time python path in the installed wrapper's
shebang and no longer inserts its own module directory into sys.path,
so the installed blueprint-compiler could not import `blueprintcompiler`
or `gi`. Add both to PYTHONPATH via the gobject wrapper.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_014SQEfRYgsssNKmsFQvszrJ
---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index f6c53be3fd4c..30352d088867 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -16,20 +16,27 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blueprint-compiler";
-  version = "0.20.4";
+  version = "0.22.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "blueprint-compiler";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dA+FQTRmTz6rl5ToZJ8CXY1Zd7Em7VwvF3U3Qoyvu80=";
+    hash = "sha256-DRpPUfiufwK2c2RW01IYIX6tgVyxfFl5hnv5F8+9aD4=";
   };
 
   postPatch = ''
     patchShebangs docs/collect-sections.py
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$out/${python3.sitePackages}"
+      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]}"
+    )
+  '';
+
   nativeBuildInputs = [
     gobject-introspection
     meson
