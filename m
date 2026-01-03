From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-ai-generativelanguage: adjust dependencies
Date: Sat, 03 Jan 2026 00:21:38 +0000
Message-ID: <476430.patch.c9753209e1ae@nixpkgs.nixlore.dev>
In-Reply-To: <476430@nixpkgs.nixlore.dev>
References: <476430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476430/commits/c9753209e1ae01cab53641c05bf399aa1657404c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #476410
(cherry picked from commit 3ec403ac1fb788593baee9781a2ef5dbdda5aad7)
---
 .../google-ai-generativelanguage/default.nix               | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
index 600828a9000f..5d88dedcd2b5 100644
--- a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
+++ b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
@@ -3,9 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   google-api-core,
+  google-auth,
   google-cloud-testutils,
   grpcio,
-  grpcio-status,
   mock,
   proto-plus,
   protobuf,
@@ -29,11 +29,12 @@ buildPythonPackage rec {
 
   dependencies = [
     google-api-core
+    google-auth
     grpcio
-    grpcio-status
     proto-plus
     protobuf
-  ];
+  ]
+  ++ google-api-core.optional-dependencies.grpc;
 
   nativeCheckInputs = [
     google-cloud-testutils
