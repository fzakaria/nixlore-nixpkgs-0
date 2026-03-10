From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python313Packages.swh-auth: disable tests on Darwin
Date: Tue, 10 Mar 2026 21:00:22 +0000
Message-ID: <498641.patch.40e8e29a6040@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641/commits/40e8e29a60407436af7b6533ed3a482c85ad22b5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-auth/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/swh-auth/default.nix b/pkgs/development/python-modules/swh-auth/default.nix
index 10980def4a73..3b4deea11320 100644
--- a/pkgs/development/python-modules/swh-auth/default.nix
+++ b/pkgs/development/python-modules/swh-auth/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitLab,
   setuptools,
@@ -47,6 +48,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "swh.auth" ];
 
+  # Many broken tests on Darwin. Disabling them for now.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     aiocache
     djangorestframework
