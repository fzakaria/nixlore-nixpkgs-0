From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwmblocks: fix build with a custom conf
Date: Sun, 06 Sep 2026 20:05:39 +0000
Message-ID: <560665.patch.1947e077af83@nixpkgs.nixlore.dev>
In-Reply-To: <560665@nixpkgs.nixlore.dev>
References: <560665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560665/commits/1947e077af832031462b0c4b958157bef0e39073
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cp command and the following comment ended up on one line, so
the comment became a cp argument.

Fixes #526258

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 pkgs/by-name/dw/dwmblocks/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwmblocks/package.nix b/pkgs/by-name/dw/dwmblocks/package.nix
index 3e9d6c92fd58..7079bb58ff21 100644
--- a/pkgs/by-name/dw/dwmblocks/package.nix
+++ b/pkgs/by-name/dw/dwmblocks/package.nix
@@ -28,7 +28,9 @@ stdenv.mkDerivation {
       configFile =
         if lib.isDerivation conf || builtins.isPath conf then conf else writeText "blocks.def.h" conf;
     in
-    lib.optionalString (conf != null) "cp ${configFile} blocks.def.h"
+    lib.optionalString (conf != null) ''
+      cp ${configFile} blocks.def.h
+    ''
     + ''
       # gcc15
       substituteInPlace dwmblocks.c \
