From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomnix: fix Python wrapper arguments with structured attrs
Date: Tue, 20 Oct 2026 08:27:04 +0000
Message-ID: <576284.patch.a48799365f1d@nixpkgs.nixlore.dev>
In-Reply-To: <576284@nixpkgs.nixlore.dev>
References: <576284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576284/commits/a48799365f1d86b4f3aeed08beacfdacd07824e1
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With structured attrs, each makeWrapperArgs element reaches makeWrapper
as a single argument, so "--prefix PATH : ..." is rejected. Pass flags
and values as separate elements.

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/by-name/sb/sbomnix/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index 8180b33f1a51..f52325d36aa4 100644
--- a/pkgs/by-name/sb/sbomnix/package.nix
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -27,16 +27,17 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        git
-        nix
-        python3.pkgs.graphviz
-        nix-visualize
-        vulnix
-        grype
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      git
+      nix
+      python3.pkgs.graphviz
+      nix-visualize
+      vulnix
+      grype
+    ])
   ];
 
   build-system = [ python3.pkgs.setuptools ];
