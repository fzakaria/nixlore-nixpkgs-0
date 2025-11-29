From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mistral-common: use sentencepiece as an optional dependency
Date: Sat, 29 Nov 2025 20:29:23 +0000
Message-ID: <466361.patch.3b186c2b36f5@nixpkgs.nixlore.dev>
In-Reply-To: <466361@nixpkgs.nixlore.dev>
References: <466361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466361/commits/3b186c2b36f5b2927e4288a303122bb2e5a89266
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not listed as a primary dependency in pyproject.toml.
---
 pkgs/development/python-modules/mistral-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 2daf4cf77c13..08f977f055a9 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -14,7 +14,6 @@
   pydantic,
   pydantic-extra-types,
   requests,
-  sentencepiece,
   tiktoken,
   typing-extensions,
 
@@ -26,6 +25,7 @@
   pycountry,
   pydantic-settings,
   pytestCheckHook,
+  sentencepiece,
   soundfile,
   soxr,
   uvicorn,
@@ -53,7 +53,6 @@ buildPythonPackage rec {
     pydantic
     pydantic-extra-types
     requests
-    sentencepiece
     tiktoken
     typing-extensions
   ];
@@ -97,7 +96,8 @@ buildPythonPackage rec {
     soundfile
     soxr
     uvicorn
-  ];
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTests = [
     # Require internet
