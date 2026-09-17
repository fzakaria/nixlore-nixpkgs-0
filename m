From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] bash: patch bashbug in preFixup for interactive bash
Date: Thu, 17 Sep 2026 10:09:12 +0000
Message-ID: <564161.patch.98973482204c@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/98973482204cfc94dbf1b4e7c3228830b2dd30ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..4e3077e0b991 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -154,17 +154,15 @@ lib.warnIf (withDocs != null)
       rm -f $out/lib/bash/Makefile.inc
     '';
 
-    postFixup =
-      if interactive then
-        ''
-          substituteInPlace "$out/bin/bashbug" \
-            --replace '#!/bin/sh' "#!$out/bin/bash"
-        ''
-      # most space is taken by locale data
-      else
-        ''
-          rm -rf "$out/share" "$out/bin/bashbug"
-        '';
+    preFixup = lib.optionalString interactive ''
+      substituteInPlace "$out/bin/bashbug" \
+        --replace-fail '#!/bin/sh' "#!$out/bin/bash"
+    '';
+
+    # most space is taken by locale data
+    postFixup = lib.optionalString (!interactive) ''
+      rm -rf "$out/share" "$out/bin/bashbug"
+    '';
 
     passthru = {
       shellPath = "/bin/bash";
