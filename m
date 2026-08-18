From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vowpal-wabbit: modernise
Date: Tue, 18 Aug 2026 19:09:37 +0000
Message-ID: <554024.patch.92cbbc9a9dc2@nixpkgs.nixlore.dev>
In-Reply-To: <554024@nixpkgs.nixlore.dev>
References: <554024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554024/commits/92cbbc9a9dc24a4db4c0c1e65cd6476c2dd3f394
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vowpal-wabbit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vo/vowpal-wabbit/package.nix b/pkgs/by-name/vo/vowpal-wabbit/package.nix
index 8083986d2e27..53db42e22a73 100644
--- a/pkgs/by-name/vo/vowpal-wabbit/package.nix
+++ b/pkgs/by-name/vo/vowpal-wabbit/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vowpal-wabbit";
   version = "9.11.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "VowpalWabbit";
     repo = "vowpal_wabbit";
@@ -36,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "add_library(RapidJSON INTERFACE)" ""
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     help2man
@@ -75,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Machine learning system focused on online reinforcement learning";
     homepage = "https://github.com/VowpalWabbit/vowpal_wabbit/";
+    changelog = "https://github.com/VowpalWabbit/vowpal_wabbit/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     longDescription = ''
       Machine learning system which pushes the frontier of machine learning with techniques such as online,
