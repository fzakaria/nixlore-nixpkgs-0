From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: 1.43.3 -> 1.57.1
Date: Thu, 15 Oct 2026 21:51:03 +0000
Message-ID: <569751.c6203022541@nixpkgs.nixlore.dev>
In-Reply-To: <569751@nixpkgs.nixlore.dev>
References: <569751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569751#issuecomment-6203022541
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops the schemas that were previously included, so cfn-lint will no longer do anything useful without network. The schemas were removed from the git source with aws-cloudformation/cfn-lint#4539, but added to the sdist in aws-cloudformation/cfn-lint#4573. Building from the sdist works for me:


```diff
-  fetchFromGitHub,
+  fetchPypi,
...
-  src = fetchFromGitHub {
-    owner = "aws-cloudformation";
-    repo = "cfn-lint";
-    tag = "v${version}";
-    hash = "sha256-rk7CZOg7i/hgMZFk2hoMrTc6JR5dDRZyR5pMk7wcP1A=";
+  src = fetchPypi {
+    pname = "cfn_lint";
+    inherit version;
+    hash = "sha256-33Ldhi2cnf3Pgx28R1Hiwv+vdRmJRQuexQTf1ywy2g0=";
   };
...
     "test_update_force"
+    # Reads repository files that are not in the PyPI sdist
+    "test_get_results_copies_default_values_per_region"
   ];
```

`test/integration` still has to stay disabled because it uses `cfn-lint --update-specs` to download latest schemas.
