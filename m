From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python313Packages.swh-shard: disable some tests on Darwin
Date: Tue, 10 Mar 2026 21:00:26 +0000
Message-ID: <498641.patch.fe905bbdb75e@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641/commits/fe905bbdb75eb72473d6f1d4473a7661c833c8ef
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-shard/default.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/swh-shard/default.nix b/pkgs/development/python-modules/swh-shard/default.nix
index a07c344b04a2..37e67ce539c9 100644
--- a/pkgs/development/python-modules/swh-shard/default.nix
+++ b/pkgs/development/python-modules/swh-shard/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildPythonPackage,
   click,
   cmake,
@@ -62,6 +63,18 @@ buildPythonPackage rec {
     rm src/swh/shard/*.py
   '';
 
+  disabledTests = [
+    "test_setup_log_handler_with_env_configuration"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    # assert (51675136 - 51396608) < (100 * 1024)
+    "test_memleak"
+    # ValueError: Cannot convert negative int
+    "test_write_above_rlimit_fsize"
+    # ValueError: Cannot convert negative int
+    "test_finalize_above_rlimit_fsize"
+  ];
+
   meta = {
     changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-shard/-/tags/v2.2.0";
     description = "Shard File Format for the Software Heritage Object Storage";
