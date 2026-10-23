From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ldappool: fix build on `aarch64-darwin`
Date: Fri, 23 Oct 2026 04:36:09 +0000
Message-ID: <577659.patch.87f88093e4ab@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659/commits/87f88093e4abcf9062d301260bd5be51a4ea1ee3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `test_pool_full` can pass with sandboxProfile defined, but even with the
  relaxed profile it's prone to failure on this platform
---
 pkgs/development/python-modules/ldappool/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/ldappool/default.nix b/pkgs/development/python-modules/ldappool/default.nix
index 2b59a76ceb61..e7d0ae891d09 100644
--- a/pkgs/development/python-modules/ldappool/default.nix
+++ b/pkgs/development/python-modules/ldappool/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  stdenv,
   pbr,
   python-ldap,
   prettytable,
@@ -44,6 +45,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ldappool" ];
 
+  disabledTests = lib.optionals stdenv.buildPlatform.isDarwin [
+    # very flaky on aarch64-darwin, especially under high system load
+    # always fails at this assertion:
+    #   https://opendev.org/openstack/ldappool/src/commit/322e0d753f20a9eb7f9bd27afe2271b33c6aedbb/ldappool/tests/test_ldappool.py#L203
+    "test_pool_full"
+  ];
+
   meta = {
     description = "Simple connector pool for python-ldap";
     homepage = "https://opendev.org/openstack/ldappool/";
