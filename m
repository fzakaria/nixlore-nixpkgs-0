From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: fix PYTHONPATH patch header attribution
Date: Sat, 13 Dec 2025 12:41:00 +0000
Message-ID: <470426.patch.d7eb37f40340@nixpkgs.nixlore.dev>
In-Reply-To: <470426@nixpkgs.nixlore.dev>
References: <470426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470426/commits/d7eb37f40340becfb088819429c1be6a9b043075
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the course of updating this patch to apply cleanly I'd
accidentally erased evidence of Andreas Rammhold's earlier work.
Updating the patch header and formatting to amend this error.

Co-authored-by: Andreas Rammhold <andreas@rammhold.de>
---
 .../0001-NIXOS-don-t-ignore-PYTHONPATH.patch  | 29 +++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch b/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
index 185d6effa25e..da4facbd5d2b 100644
--- a/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
+++ b/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
@@ -1,21 +1,20 @@
 commit c534a831c2f7186ebabe4e17f1e1df6d11ebff89
-Author: Samuel Rounce <me@samuelrounce.co.uk>
+From: Andreas Rammhold <andreas@rammhold.de>
 Date:   Thu Sep 5 22:17:21 2024 +0100
+Subject: [PATCH] NIXOS: don't ignore PYTHONPATH
 
-    [PATCH] NIXOS: don't ignore PYTHONPATH
-    
-    On NixOS or rather within nixpkgs we provide the runtime Python
-    packages via the PYTHONPATH environment variable. FreeCAD tries its
-    best to ignore Python environment variables that are being inherited
-    from the environment. For Python versions >=3.11 it also tries to
-    initialize the interpreter config without any environmental data. We
-    have to initialize the configuration *with* the information from the
-    environment for our packaging to work.
-    
-    Upstream has purposely isolated the environments AFAIK and thus
-    shouldn't accept this patch (as is). What they might accept (once
-    support for older Python versions has been dropped) is removing the
-    PYTHONPATH specific putenv calls.
+On NixOS or rather within nixpkgs we provide the runtime Python
+packages via the PYTHONPATH environment variable. FreeCAD tries its
+best to ignore Python environment variables that are being inherited
+from the environment. For Python versions >=3.11 it also tries to
+initialize the interpreter config without any environmental data. We
+have to initialize the configuration *with* the information from the
+environment for our packaging to work.
+
+Upstream has purposely isolated the environments AFAIK and thus
+shouldn't accept this patch (as is). What they might accept (once
+support for older Python versions has been dropped) is removing the
+PYTHONPATH specific putenv calls.
 ---
  src/Base/Interpreter.cpp | 1 +
  src/Main/MainGui.cpp     | 3 ---
