From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osmpythontools: disable under Python 3.14
Date: Fri, 09 Jan 2026 01:29:48 +0000
Message-ID: <478229.c3726669117@nixpkgs.nixlore.dev>
In-Reply-To: <478229@nixpkgs.nixlore.dev>
References: <478229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478229#issuecomment-3726669117
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, applying the change from PR jazzband/geojson#240 with
```diff
diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index 4088d11c34b1..de084bbd8090 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   unittestCheckHook,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -18,6 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/jazzband/geojson/commit/2584c0de5651bd694499449f9da5321b15597270.patch";
+      hash = "sha256-64LPEwC1qc83wF48878fH31CVFn2txTmSxxr0cnQbRg=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "geojson" ];
```
seems to suffice to get `osmpythontools` to work fine in Python 3.14:

```bash
nix-shell -p 'python314.withPackages (ps: [ps.osmpythontools])' -I nixpkgs=. --command 'python -c "from OSMPythonTools.api import Api; api = Api(); way = api.query(\"way/5887599\"); print(way.tag(\"architect\"))"'
```
→ `Johann Lucas von Hildebrandt`
