From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.argostranslate: add missing dependency sacremoses
Date: Tue, 17 Feb 2026 03:49:35 +0000
Message-ID: <491264.patch.bd6a5683aa54@nixpkgs.nixlore.dev>
In-Reply-To: <491264@nixpkgs.nixlore.dev>
References: <491264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491264/commits/bd6a5683aa54ed6f471eda3f2da3feefed8ef6c6
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argostranslate, and therefore libretranslate, requires this package to
tokenize text.
---
 pkgs/development/python-modules/argostranslate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
index 512ebcc3449c..03cf9ab06c1d 100644
--- a/pkgs/development/python-modules/argostranslate/default.nix
+++ b/pkgs/development/python-modules/argostranslate/default.nix
@@ -5,6 +5,7 @@
   pytestCheckHook,
   ctranslate2,
   ctranslate2-cpp,
+  sacremoses,
   sentencepiece,
   stanza,
 }:
@@ -30,6 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     ctranslate2OneDNN
+    sacremoses
     sentencepiece
     stanza
   ];
