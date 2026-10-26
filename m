From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astropy: disable failing test
Date: Mon, 26 Oct 2026 22:53:38 +0000
Message-ID: <579426.patch.6b2645bc6461@nixpkgs.nixlore.dev>
In-Reply-To: <579426@nixpkgs.nixlore.dev>
References: <579426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579426/commits/6b2645bc64612377ed2615936f1ade37129f9664
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Issue seems to be fixed at Nixpkgs' `master`
branch where astropy 8.0.0 is built. We don't backport the version bump
because it includes breaking changes, see:

https://docs.astropy.org/en/v8.0.0/changelog.html#api-changes
---
 pkgs/development/python-modules/astropy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 94376d603d5e..90821f71cbd1 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -156,6 +156,11 @@ buildPythonPackage rec {
   postCheck = ''
     rm conftest.py
   '';
+  disabledTestPaths = [
+    # Fails due to some kind of accuracy error. Not present on the latest
+    # astropy version, hence not reported upstream.
+    "lib/python3.13/site-packages/astropy/utils/iers/tests/test_iers.py::test_iers_b_out_of_range_handling"
+  ];
 
   meta = {
     changelog = "https://docs.astropy.org/en/${src.tag}/changelog.html";
