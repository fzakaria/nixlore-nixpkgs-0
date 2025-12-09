From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dream-html: 3.11.1 -> 3.11.2
Date: Tue, 09 Dec 2025 15:40:09 +0000
Message-ID: <468160.rc2603205487@nixpkgs.nixlore.dev>
In-Reply-To: <468160.patch.5cb4763dfc6b@nixpkgs.nixlore.dev>
References: <468160@nixpkgs.nixlore.dev> <468160.patch.5cb4763dfc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468160#discussion_r2603205487
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/pure.nix b/pkgs/development/ocaml-modules/dream-html/pure.nix
> @@ -7,13 +7,13 @@
>  
>  buildDunePackage rec {

please use `finalAttrs` pattern and add package metadata

```diff
diff --git i/pkgs/development/ocaml-modules/dream-html/pure.nix w/pkgs/development/ocaml-modules/dream-html/pure.nix
index 5e59b38125b8..b6b2776e4457 100644
--- i/pkgs/development/ocaml-modules/dream-html/pure.nix
+++ w/pkgs/development/ocaml-modules/dream-html/pure.nix
@@ -5,22 +5,26 @@
   uri,
 }:

-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pure-html";
   version = "3.11.2";

   src = fetchFromGitHub {
     owner = "yawaramin";
     repo = "dream-html";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/I233A86T+QEb2qbSHucgzRzYEjS08eKezSXOwz2ml0=";
   };

   propagatedBuildInputs = [ uri ];

+  doCheck = true;
+
   meta = {
+    homepage = "https://github.com/yawaramin/dream-html";
     description = "Write HTML directly in your OCaml source files with editor support";
+    changelog = "https://raw.githubusercontent.com/yawaramin/dream-html/refs/tags/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.naora ];
   };
-}
+})
```
