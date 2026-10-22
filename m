From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomnix: fix build errors with recent staging
Date: Thu, 22 Oct 2026 07:35:53 +0000
Message-ID: <577215.patch.049cc3dc64cb@nixpkgs.nixlore.dev>
In-Reply-To: <577215@nixpkgs.nixlore.dev>
References: <577215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577215/commits/049cc3dc64cbfe18688d6562cb74165790bbd881
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomnix/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index 8180b33f1a51..77aa29beb395 100644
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
+    "${lib.makeBinPath [
+      git
+      nix
+      python3.pkgs.graphviz
+      nix-visualize
+      vulnix
+      grype
+    ]}"
   ];
 
   build-system = [ python3.pkgs.setuptools ];
