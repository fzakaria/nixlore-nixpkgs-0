From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python2Packages.buildPythonPackage: port respect user-specified passthru attrs
Date: Wed, 29 Apr 2026 21:13:36 +0000
Message-ID: <514861.patch.476a17af53ef@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861/commits/476a17af53ef2501f429e530bd055719376a226d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit d6a757bb01b6
("buildPython*: prioritize user-specified passthru attrs").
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
