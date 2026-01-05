From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.llama-cpp-python: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:36 +0000
Message-ID: <477273.patch.d85a97e5fd66@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/d85a97e5fd66c5f3b1c0c9711218c42c3e4ba5f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 5e028cc7033391fce812f4b2648cc39c77aece9c)
---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 08597d833e76..de5ed9fa0f17 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -38,7 +38,7 @@
 let
   stdenvTarget = if cudaSupport then gcc13Stdenv else stdenv;
 in
-buildPythonPackage rec {
+buildPythonPackage.override { stdenv = stdenvTarget; } rec {
   pname = "llama-cpp-python";
   version = "0.3.16";
   pyproject = true;
@@ -104,8 +104,6 @@ buildPythonPackage rec {
     ]
   );
 
-  stdenv = stdenvTarget;
-
   dependencies = [
     diskcache
     jinja2
