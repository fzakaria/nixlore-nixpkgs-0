From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-query-parsers: add pyprojectVersionPatchHook
Date: Tue, 04 Aug 2026 10:21:00 +0000
Message-ID: <549089.patch.8105ddf084e3@nixpkgs.nixlore.dev>
In-Reply-To: <549089@nixpkgs.nixlore.dev>
References: <549089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549089/commits/8105ddf084e3d1daa08f7d4334ae0e7d48ff5b41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fast-query-parsers/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fast-query-parsers/default.nix b/pkgs/development/python-modules/fast-query-parsers/default.nix
index 10bf15c17c79..f9b12f29fc84 100644
--- a/pkgs/development/python-modules/fast-query-parsers/default.nix
+++ b/pkgs/development/python-modules/fast-query-parsers/default.nix
@@ -4,6 +4,7 @@
   cargo,
   fetchFromGitHub,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   rustc,
   rustPlatform,
@@ -34,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     rustc
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fast_query_parsers" ];
