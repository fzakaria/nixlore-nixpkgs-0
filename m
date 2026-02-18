From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl: avoid overriding env
Date: Wed, 18 Feb 2026 09:33:22 +0000
Message-ID: <491694.patch.31697159c3bf@nixpkgs.nixlore.dev>
In-Reply-To: <491694@nixpkgs.nixlore.dev>
References: <491694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491694/commits/31697159c3bff932c3f09f6ec73ec3b5d440133e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl/package.nix b/pkgs/by-name/ku/kubectl/package.nix
index a4a76bc4b211..07a992ecdc6f 100644
--- a/pkgs/by-name/ku/kubectl/package.nix
+++ b/pkgs/by-name/ku/kubectl/package.nix
@@ -1,6 +1,13 @@
 { lib, kubernetes }:
-
-kubernetes.overrideAttrs (_: {
+let
+  kubernetes' = kubernetes.override {
+    components = [
+      "cmd/kubectl"
+      "cmd/kubectl-convert"
+    ];
+  };
+in
+kubernetes'.overrideAttrs (_: {
   pname = "kubectl";
 
   outputs = [
@@ -9,11 +16,6 @@ kubernetes.overrideAttrs (_: {
     "convert"
   ];
 
-  env.WHAT = toString [
-    "cmd/kubectl"
-    "cmd/kubectl-convert"
-  ];
-
   installPhase = ''
     runHook preInstall
     install -D _output/local/go/bin/kubectl -t $out/bin
