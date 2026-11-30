From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] amazon-ssm-agent: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:52 +0000
Message-ID: <595864.patch.4c69da822260@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/4c69da8222602c4abf2720a9a5819d85c9b063b9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index d72198e8c88e..90bfe56c9b5c 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   darwin,
   fetchFromGitHub,
-  substitute,
+  replaceVars,
   coreutils,
   unixtools,
   util-linux,
@@ -65,13 +65,8 @@ buildGoModule (finalAttrs: {
     # They run a tool on the build platform in a way that isn't quite
     # compatible with cross (`go run`). Simplest thing is to just make
     # the file with a hardcoded value, as we already have it from attrs.
-    (substitute {
-      src = ./0001-makefile-don-t-use-tool-to-generate-version-file.patch;
-      substitutions = [
-        "--subst-var-by"
-        "VERSION"
-        finalAttrs.version
-      ];
+    (replaceVars ./0001-makefile-don-t-use-tool-to-generate-version-file.patch {
+      VERSION = finalAttrs.version;
     })
   ];
 
