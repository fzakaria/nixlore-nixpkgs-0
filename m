From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python2Packages.buildPythonPackage: passthru disabled
Date: Sun, 04 Jan 2026 20:57:36 +0000
Message-ID: <476950.patch.93b2914ce9e4@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/93b2914ce9e49020fa34c9454525d7a50632105d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit 8fd082ed7f78
("mk-python-derivation: passthru disabled").

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
(cherry picked from commit bd2285a8a5bb61d747d80324746272eb041977d6)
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
