From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Revert "python3Packages.mistral-common: use sentencepiece as an optional dependency"
Date: Sun, 14 Dec 2025 02:07:15 +0000
Message-ID: <470582.patch.bd8307f61791@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/bd8307f617919db6e1234e245986e8f9aff5283b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3b186c2b36f5b2927e4288a303122bb2e5a89266.
---
 pkgs/development/python-modules/mistral-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 08f977f055a9..2daf4cf77c13 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -14,6 +14,7 @@
   pydantic,
   pydantic-extra-types,
   requests,
+  sentencepiece,
   tiktoken,
   typing-extensions,
 
@@ -25,7 +26,6 @@
   pycountry,
   pydantic-settings,
   pytestCheckHook,
-  sentencepiece,
   soundfile,
   soxr,
   uvicorn,
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     pydantic
     pydantic-extra-types
     requests
+    sentencepiece
     tiktoken
     typing-extensions
   ];
@@ -96,8 +97,7 @@ buildPythonPackage rec {
     soundfile
     soxr
     uvicorn
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
+  ];
 
   disabledTests = [
     # Require internet
