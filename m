From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunatone-rest-api-client: 0.6.0 -> 0.6.3
Date: Mon, 02 Feb 2026 22:51:44 +0000
Message-ID: <486397.patch.89dac9a64dc3@nixpkgs.nixlore.dev>
In-Reply-To: <486397@nixpkgs.nixlore.dev>
References: <486397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486397/commits/89dac9a64dc3b04a79457b9a85067962676f9a7e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/lunatone-public/lunatone-rest-api-client/-/compare/v0.6.0...0.6.3

Changelog: https://gitlab.com/lunatone-public/lunatone-rest-api-client/-/blob/v0.6.3/CHANGELOG.md
---
 .../python-modules/lunatone-rest-api-client/default.nix    | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
index 5f91cf2e06b8..8ddd33ad1248 100644
--- a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
+++ b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "lunatone-rest-api-client";
-  version = "0.6.0";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "lunatone-public";
     repo = "lunatone-rest-api-client";
     tag = "v${version}";
-    hash = "sha256-kPvHyabiT+Vl+/yCGQxyD16HPoOKsL7ij3c0LO3qNe8=";
+    hash = "sha256-KP+i5TmvCkdyIiuGiP9H8GmRC2+/r7QCqmzD+/2+tU8=";
   };
 
   build-system = [ hatchling ];
@@ -27,7 +27,8 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     pydantic
-  ];
+  ]
+  ++ aiohttp.optional-dependencies.speedups;
 
   pythonImportsCheck = [ "lunatone_rest_api_client" ];
 
