From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python2Packages.buildPythonPackage: passthru disabled
Date: Wed, 29 Apr 2026 21:13:37 +0000
Message-ID: <514861.patch.97791b27f7db@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861/commits/97791b27f7dbf822be3c73bfdbb8fa40c29f7d88
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit 8fd082ed7f78
("mk-python-derivation: passthru disabled").

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 .../interpreters/python/python2/mk-python-derivation.nix       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 49799eb54af3..46208f29d480 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -270,6 +270,9 @@ let
         outputs = outputs ++ lib.optional withDistOutput "dist";
 
         passthru = {
+          inherit
+            disabled
+            ;
           updateScript =
             let
               filename = builtins.head (lib.splitString ":" self.meta.position);
