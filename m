From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslo-concurrency: 7.2.0 -> 7.3.0
Date: Sun, 11 Jan 2026 20:11:57 +0000
Message-ID: <479133.patch.b6f4fbf448c5@nixpkgs.nixlore.dev>
In-Reply-To: <479133@nixpkgs.nixlore.dev>
References: <479133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479133/commits/b6f4fbf448c568f0dd5de0cdce44a814bdce3369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-concurrency/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index 2e473ae3e58d..e9244c7bc843 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "oslo-concurrency";
-  version = "7.2.0";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.concurrency";
     tag = version;
-    hash = "sha256-72KatSWTCx4hyUel2Fu5yiqrdYveRGruvJDWWo1hkIk=";
+    hash = "sha256-vZWEeyYkdUl9EL4bw6AIbZgVpKXgakvRyFkQAT5GqJ4=";
   };
 
   postPatch = ''
@@ -38,6 +38,9 @@ buildPythonPackage rec {
       --replace-fail "/bin/bash" "${bash}/bin/bash" \
       --replace-fail "/bin/true" "${coreutils}/bin/true" \
       --replace-fail "/bin/env" "${coreutils}/bin/env"
+
+    substituteInPlace pyproject.toml \
+      --replace-fail '"oslo_concurrency"' '"oslo_concurrency", "oslo_concurrency.fixture", "oslo_concurrency.tests"'
   '';
 
   env.PBR_VERSION = version;
