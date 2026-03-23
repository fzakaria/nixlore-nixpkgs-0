From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.bson: move python 3.11 compat patch to `patches`
Date: Mon, 23 Mar 2026 14:03:35 +0000
Message-ID: <502657.patch.3670638339c6@nixpkgs.nixlore.dev>
In-Reply-To: <502657@nixpkgs.nixlore.dev>
References: <502657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502657/commits/3670638339c627747cc1825bb454f6057a3cf300
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/py-bson/bson/pull/113
---
 pkgs/development/python-modules/bson/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
index 7e18eb6bcb96..4dd295d20f04 100644
--- a/pkgs/development/python-modules/bson/default.nix
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -21,6 +21,12 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # Upstream PR: https://github.com/py-bson/bson/pull/113
+    (fetchpatch {
+      name = "python-3.11.patch";
+      url = "https://github.com/py-bson/bson/commit/5346e73124de8a1f9e2a1960501416529e4cee02.patch";
+      hash = "sha256-kNs00j/FDjb2av+0WMORrCo75NcuaJXUl4SbYlksnfo=";
+    })
     # Upstream PR: https://github.com/py-bson/bson/pull/140
     (fetchpatch {
       name = "python-3.14.patch";
@@ -30,10 +36,6 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    find . -type f -name '*.py' -exec sed -i 's|assertEquals|assertEqual|g' {} +
-  '';
-
   propagatedBuildInputs = [
     python-dateutil
     six
