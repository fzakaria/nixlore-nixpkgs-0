From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move env variable(s) into env for structuredAttrs (U-Z)
Date: Wed, 18 Feb 2026 08:03:45 +0000
Message-ID: <488526.c3919288513@nixpkgs.nixlore.dev>
In-Reply-To: <488526@nixpkgs.nixlore.dev>
References: <488526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488526#issuecomment-3919288513
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ku/kubectl/package.nix b/pkgs/by-name/ku/kubectl/package.nix
index a4a76bc4b211..935764c73257 100644
--- a/pkgs/by-name/ku/kubectl/package.nix
+++ b/pkgs/by-name/ku/kubectl/package.nix
@@ -1,6 +1,6 @@
 { lib, kubernetes }:

-kubernetes.overrideAttrs (_: {
+kubernetes.overrideAttrs (old: {
   pname = "kubectl";

   outputs = [
@@ -9,10 +9,12 @@ kubernetes.overrideAttrs (_: {
     "convert"
   ];

-  env.WHAT = toString [
-    "cmd/kubectl"
-    "cmd/kubectl-convert"
-  ];
+  env = old.env // {
+    WHAT = toString [
+      "cmd/kubectl"
+      "cmd/kubectl-convert"
+    ];
+  };

   installPhase = ''
     runHook preInstall
```

This seems to fix it, though I do not like it.
