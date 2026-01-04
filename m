From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python2Packages.buildPythonPackage: port respect user-specified passthru attrs
Date: Sun, 04 Jan 2026 20:57:35 +0000
Message-ID: <476950.patch.ffc312723731@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/ffc3127237318aa1711580ea954806fa135e3ba7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit d6a757bb01b6
("buildPython*: prioritize user-specified passthru attrs").

(cherry picked from commit f2efb32a79198728d1db47a4cc79a0dd784a6370)
---
 .../python/python2/mk-python-derivation.nix   | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 19f337b127dc..49799eb54af3 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -269,14 +269,17 @@ let
 
         outputs = outputs ++ lib.optional withDistOutput "dist";
 
-        passthru.updateScript =
-          let
-            filename = builtins.head (lib.splitString ":" self.meta.position);
-          in
-          attrs.passthru.updateScript or [
-            update-python-libraries
-            filename
-          ];
+        passthru = {
+          updateScript =
+            let
+              filename = builtins.head (lib.splitString ":" self.meta.position);
+            in
+            [
+              update-python-libraries
+              filename
+            ];
+        }
+        // passthru;
 
         meta = {
           # default to python's platforms
