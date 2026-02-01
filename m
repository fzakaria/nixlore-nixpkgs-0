From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ydata-profiling: disable on python>=3.14
Date: Sun, 01 Feb 2026 21:33:52 +0000
Message-ID: <486042.patch.ff047a902334@nixpkgs.nixlore.dev>
In-Reply-To: <486042@nixpkgs.nixlore.dev>
References: <486042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486042/commits/ff047a9023340e184a1632f137822b77bfc1beea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 pkgs/development/python-modules/ydata-profiling/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 05c1e8d76d40..c8e01825f4a2 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -47,6 +48,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-CNeHsOpFkKvcCWGEholabcsqXJzINUUxFZ7I5bPBoYM=";
   };
 
+  # pydantic.v1.errors.ConfigError: unable to infer type for attribute "sortby"
+  disabled = pythonAtLeast "3.14";
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools>=72.0.0,<80.0.0" "setuptools" \
