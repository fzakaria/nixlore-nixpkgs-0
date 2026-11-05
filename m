From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: 0.30.12 -> 0.30.13
Date: Thu, 05 Nov 2026 20:08:22 +0000
Message-ID: <583767.patch.658112300339@nixpkgs.nixlore.dev>
In-Reply-To: <583767@nixpkgs.nixlore.dev>
References: <583767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583767/commits/6581123003393d655873cedd4d2564ac898cbf1e
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed Qt 6.12 support properly (#2515), so drop the
-without-qtbinding workaround and build with full Qt GSI bindings
again.

Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/kl/klayout/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index 6721ab365362..c339141fc368 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "klayout";
-  version = "0.30.12";
+  version = "0.30.13";
 
   src = fetchFromGitHub {
     owner = "KLayout";
     repo = "klayout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZNljSRX7zAS8owzc6qxwsU2CBjS7j1IFzKeNh1DOlBU=";
+    hash = "sha256-XPHV0pfHnRuwnMU5FLwPFyJramP23dLxPbCRc7NcGMs=";
   };
 
   __structuredAttrs = true;
@@ -76,8 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       -rpath $out/lib \
       -libpng \
       -libcurl \
-      -libexpat \
-      -without-qtbinding # avoids https://github.com/KLayout/klayout/issues/2515 (Qt 6.12)
+      -libexpat
 
     runHook postBuild
   '';
