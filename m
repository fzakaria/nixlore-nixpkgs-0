From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.replicate: disable on python 3.14
Date: Sun, 10 May 2026 06:09:36 +0000
Message-ID: <518598.patch.0800b61447a3@nixpkgs.nixlore.dev>
In-Reply-To: <518598@nixpkgs.nixlore.dev>
References: <518598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518598/commits/0800b61447a3096b16e410e0c11bed86803cd8fb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/replicate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/replicate/default.nix b/pkgs/development/python-modules/replicate/default.nix
index ee7b4587c82c..f00228e704ab 100644
--- a/pkgs/development/python-modules/replicate/default.nix
+++ b/pkgs/development/python-modules/replicate/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   httpx,
   packaging,
@@ -18,6 +19,9 @@ buildPythonPackage rec {
   version = "1.1.0b3";
   pyproject = true;
 
+  # uses pydantic.v1 compat layer, unsupported on 3.14
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "replicate";
     repo = "replicate-python";
