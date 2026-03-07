From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-insta: 0.3.0 -> 0.4.1
Date: Sat, 07 Mar 2026 09:11:09 +0000
Message-ID: <497497.patch.1c9c3372865e@nixpkgs.nixlore.dev>
In-Reply-To: <497497@nixpkgs.nixlore.dev>
References: <497497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497497/commits/1c9c3372865e096815f14a05d62d279d0b3c76c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vberlier/pytest-insta/blob/vv0.4.1/CHANGELOG.md
---
 .../python-modules/pytest-insta/default.nix       | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-insta/default.nix b/pkgs/development/python-modules/pytest-insta/default.nix
index 7367bf06824f..f67ebd1d0a07 100644
--- a/pkgs/development/python-modules/pytest-insta/default.nix
+++ b/pkgs/development/python-modules/pytest-insta/default.nix
@@ -4,23 +4,30 @@
   fetchFromGitHub,
   pytest,
   pytestCheckHook,
+  uv-build,
   wrapt,
-  poetry-core,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-insta";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vberlier";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-kXsKM84yXdGE89KxUtxT2mINmS2lXkuEqB6a9oXZqGo=";
+    hash = "sha256-zOhWDaCGkE/Ke2MLRyttDH85t+I9kfBZZwVDRN1sprs=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.8,<0.10.0" "uv_build"
+  '';
+
+  pythonRelaxDeps = [ "wrapt" ];
+
+  build-system = [ uv-build ];
 
   buildInputs = [ pytest ];
 
