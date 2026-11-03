From: "mcallen" <mcallen71398@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newelle: 1.5.0 -> 1.6.1
Date: Tue, 03 Nov 2026 20:23:15 +0000
Message-ID: <582813.patch.ebc701380337@nixpkgs.nixlore.dev>
In-Reply-To: <582813@nixpkgs.nixlore.dev>
References: <582813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582813/commits/ebc7013803376fd853fcf337e1c8b99dcc803616
X-GitHub-Login: That1LinuxGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6-sol
---
 pkgs/by-name/ne/newelle/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index aabdbfbe1f0a..a73078540420 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -28,7 +28,7 @@ let
     }
   );
 
-  version = "1.5.0";
+  version = "1.6.1";
 in
 pythonPackages.buildPythonApplication {
   pname = "newelle";
@@ -39,12 +39,12 @@ pythonPackages.buildPythonApplication {
     owner = "qwersyk";
     repo = "Newelle";
     tag = version;
-    hash = "sha256-P+bwcqrF9BTKFb47vVBO1GzFaqb6zMpaeYlI2g9rhX4=";
+    hash = "sha256-myVEdqIcAKx+RAoy3h4rmhW+vYAlBwnXTa8uiwvLfiY=";
   };
 
   postPatch = ''
     substituteInPlace src/utility/pip.py \
-      --replace-fail "# Manage pip path locking" "return None"
+      --replace-fail "global PIP_INSTALLED" "return None"
   '';
 
   nativeBuildInputs = [
@@ -81,11 +81,16 @@ pythonPackages.buildPythonApplication {
     tiktoken
     openai
     ollama
+    faiss-cpu
     llama-index-core
     llama-index-readers-file
+    llama-index-vector-stores-faiss
     google-genai
     anthropic
     mcp
+    ddgs
+    markdownify
+    huggingface-hub
   ];
 
   postInstallCheck = ''
