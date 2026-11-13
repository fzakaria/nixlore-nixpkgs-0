From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] flamerobin: fix license
Date: Fri, 13 Nov 2026 11:32:06 +0000
Message-ID: <587622.patch.781e1c6ccd75@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/781e1c6ccd75fb2b89a70c302c6bc92ccbad90f3
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/fl/flamerobin/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flamerobin/package.nix b/pkgs/by-name/fl/flamerobin/package.nix
index 924b04ae060f..c2027f8898a4 100644
--- a/pkgs/by-name/fl/flamerobin/package.nix
+++ b/pkgs/by-name/fl/flamerobin/package.nix
@@ -32,7 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Database administration tool for Firebird RDBMS";
     homepage = "https://github.com/mariuz/flamerobin";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      (lib.licenses.mkLicense {
+        shortName = "ibpp";
+        fullName = "IBPP License v1.1";
+        url = "https://ibpp.sourceforge.io/license";
+      })
+      lib.licenses.lgpl2Only
+    ];
     maintainers = with lib.maintainers; [ uralbash ];
     platforms = lib.platforms.unix;
     mainProgram = "flamerobin";
