From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.affinegap: 1.12 -> 2"
Date: Wed, 06 May 2026 01:01:32 +0000
Message-ID: <517093.patch.8e03288f3955@nixpkgs.nixlore.dev>
In-Reply-To: <517093@nixpkgs.nixlore.dev>
References: <517093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517093/commits/8e03288f3955fb2bb93bb3d92e3023c85c960ac1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 640e5521b9828ee0025447a3b4ee2bbe3dddd102.

The "pypideploy2" tag is much older than the "v1.12" tag and does not
correspond to a major version 2.
---
 pkgs/development/python-modules/affinegap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
index 671e4c2073b8..6d315b347729 100644
--- a/pkgs/development/python-modules/affinegap/default.nix
+++ b/pkgs/development/python-modules/affinegap/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "affinegap";
-  version = "2";
+  version = "1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dedupeio";
     repo = "affinegap";
-    tag = "pypideploy${version}";
-    hash = "sha256-TuydLF3YfeVIP2y2uDQH+oZ9Y2b325ZFEM0Fiu0Xhus=";
+    tag = "v${version}";
+    hash = "sha256-9eX41eoME5Vdtq+c04eQbMYnViy6QKOhKkafrkeMylI=";
   };
 
   build-system = [
