From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 04:16:16 +0000
Message-ID: <491271.patch.c05a9030f15e@nixpkgs.nixlore.dev>
In-Reply-To: <491271@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271/commits/c05a9030f15eaae290d52985c930079a23405963
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to bumping the version, this commit:

1. Removes `six` and adds `regex` as a dependency.

2. Changes upstream from `alvations` to `hplt-project` based on the homepage
link in https://pypi.org/project/sacremoses/.
---
 .../python-modules/sacremoses/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
index 9bcfb97d989b..82e0d80ba537 100644
--- a/pkgs/development/python-modules/sacremoses/default.nix
+++ b/pkgs/development/python-modules/sacremoses/default.nix
@@ -3,29 +3,29 @@
   lib,
   fetchFromGitHub,
   click,
-  six,
-  tqdm,
   joblib,
+  tqdm,
+  regex,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "sacremoses";
-  version = "0.0.35";
+  version = "0.1.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "alvations";
+    owner = "hplt-project";
     repo = "sacremoses";
     rev = version;
-    sha256 = "1gzr56w8yx82mn08wax5m0xyg15ym4ri5l80gmagp8r53443j770";
+    sha256 = "sha256-ked6/8oaGJwVW1jvpjrWtJYfr0GKUHdJyaEuzid/S3M=";
   };
 
   propagatedBuildInputs = [
     click
-    six
-    tqdm
     joblib
+    tqdm
+    regex
   ];
 
   nativeCheckInputs = [ pytest ];
