From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.lancedb: skip flaky test on darwin
Date: Mon, 22 Dec 2025 13:52:24 +0000
Message-ID: <473294.patch.f94abb3afd30@nixpkgs.nixlore.dev>
In-Reply-To: <473294@nixpkgs.nixlore.dev>
References: <473294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473294/commits/f94abb3afd3041f959562e56dae986fd8da1f676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lancedb/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index cc87ea7c4a5c..b459987f25c1 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -105,6 +105,13 @@ buildPythonPackage rec {
 
   disabledTestMarks = [ "slow" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Flaky (even when the sandbox is disabled):
+    # FileNotFoundError: [Errno 2] Cannot delete directory '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts':
+    # Cannot get information for path '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts/.tmppyKXfw'
+    "test_create_index_from_table"
+  ];
+
   disabledTestPaths = [
     # touch the network
     "test_namespace_integration.py"
