From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cpp-python: modernize
Date: Sun, 04 Oct 2026 16:09:59 +0000
Message-ID: <570212.patch.dad04114ebf5@nixpkgs.nixlore.dev>
In-Reply-To: <570212@nixpkgs.nixlore.dev>
References: <570212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570212/commits/dad04114ebf5f4ba7d8acba3fbb368e0966efe13
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/llama-cpp-python/default.nix          | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 0f997b0c55c7..e653fe0c5e36 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -34,15 +34,16 @@
   cudaPackages ? { },
 
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llama-cpp-python";
   version = "0.3.23";
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abetlen";
     repo = "llama-cpp-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LqSgohfTv02RNZGMjKG0Pq2vHuIX+446uI2Q3KRmnzI=";
     fetchSubmodules = true;
   };
@@ -132,11 +133,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for llama.cpp";
     homepage = "https://github.com/abetlen/llama-cpp-python";
-    changelog = "https://github.com/abetlen/llama-cpp-python/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/abetlen/llama-cpp-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       booxter
       kirillrdy
     ];
   };
-}
+})
