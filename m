From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ddgs: v9.5.5 -> v9.6.1
Date: Thu, 16 Oct 2025 22:03:16 +0000
Message-ID: <452746.patch.f649c74172c7@nixpkgs.nixlore.dev>
In-Reply-To: <452746@nixpkgs.nixlore.dev>
References: <452746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452746/commits/f649c74172c75ae6587a2d6636809ceebb068bfd
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/deedy5/ddgs/compare/v9.5.5...v9.6.1
---
 pkgs/development/python-modules/ddgs/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index f4381e115d1b..807215234445 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -6,19 +6,21 @@
   click,
   primp,
   lxml,
+  httpx,
+  h2,
   versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "ddgs";
-  version = "9.5.5";
+  version = "9.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
     tag = "v${version}";
-    hash = "sha256-Pwl6fCEBj+eUXYEf4wCTw1fpKZh3j4IVC6SW0Vqcmf4=";
+    hash = "sha256-NaOwklHea3TUDa2M23X549IiX5zP87N9qWKkr5PObLY=";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +29,12 @@ buildPythonPackage rec {
     click
     primp
     lxml
-  ];
+    httpx
+    h2
+  ]
+  ++ httpx.optional-dependencies.http2
+  ++ httpx.optional-dependencies.socks
+  ++ httpx.optional-dependencies.brotli;
 
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
