From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hf-xet: enable tests
Date: Mon, 24 Aug 2026 00:25:28 +0000
Message-ID: <555905.patch.05c817245c6b@nixpkgs.nixlore.dev>
In-Reply-To: <555905@nixpkgs.nixlore.dev>
References: <555905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555905/commits/05c817245c6bbfa6ae7985054855773c118d6cfb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/hf-xet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index 68fc86f9a20c..ba1821fa8127 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -5,6 +5,7 @@
   pkg-config,
   rustPlatform,
   openssl,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -46,8 +47,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "hf_xet" ];
 
-  # No tests (yet?)
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Xet client tech, used in huggingface_hub";
