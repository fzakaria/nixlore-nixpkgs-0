From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomysql: 0.2.0 -> 0.3.2
Date: Fri, 14 Nov 2025 08:55:11 +0000
Message-ID: <461509.patch.0494240fdb8f@nixpkgs.nixlore.dev>
In-Reply-To: <461509@nixpkgs.nixlore.dev>
References: <461509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461509/commits/0494240fdb8fd2fdc780a039389f1203ad5d109c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-62611 / GHSA-r397-ff8c-wv2g.

https://github.com/aio-libs/aiomysql/releases/tag/v0.3.2
(cherry picked from commit 1e73531950cd249c346d041e89c9ac4319c2b7c1)
---
 .../python-modules/aiomysql/default.nix           | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
index 09f69113a75b..3b83b5ff402d 100644
--- a/pkgs/development/python-modules/aiomysql/default.nix
+++ b/pkgs/development/python-modules/aiomysql/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pymysql,
   pythonOlder,
   setuptools,
@@ -12,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiomysql";
-  version = "0.2.0";
+  version = "0.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,19 +20,9 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiomysql";
     tag = "v${version}";
-    hash = "sha256-m/EgoBU3e+s3soXyYtACMDSjJfMLBOk/00qPtgawwQ8=";
+    hash = "sha256-DBNLmroR1W/gsYtW0iGNpki6EYUq6MyHI2pCRdyapU4=";
   };
 
-  patches = [
-    # https://github.com/aio-libs/aiomysql/pull/955
-    (fetchpatch {
-      name = "remove-setuptools-scm-git-archive-dependency.patch";
-      url = "https://github.com/aio-libs/aiomysql/commit/fee997d2e848b634a84ce0c4e9025e3b3e761640.patch";
-      hash = "sha256-qKcOfdDaA9DLS2fdHOEUW37aCCdtZjN0zsFV9dK/umQ=";
-      includes = [ "pyproject.toml" ];
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
