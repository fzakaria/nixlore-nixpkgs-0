From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rosbags: add missing safelz4 dependency on python >=3.14
Date: Mon, 05 Jan 2026 02:38:52 +0000
Message-ID: <477020.patch.1223c633f449@nixpkgs.nixlore.dev>
In-Reply-To: <477020@nixpkgs.nixlore.dev>
References: <477020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477020/commits/1223c633f4499cefcd6230fc100d6052f1cb093a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/rosbags/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index d6c533212ac6..5d48479bb73d 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  buildPythonPackage,
   fetchFromGitLab,
+  buildPythonPackage,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -11,6 +12,7 @@
   lz4,
   numpy,
   ruamel-yaml,
+  safelz4,
   typing-extensions,
   zstandard,
 
@@ -44,7 +46,8 @@ buildPythonPackage rec {
     ruamel-yaml
     typing-extensions
     zstandard
-  ];
+  ]
+  ++ lib.optional (pythonAtLeast "3.14") safelz4;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
