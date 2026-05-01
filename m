From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyads: disable flaky network tests
Date: Fri, 01 May 2026 03:42:29 +0000
Message-ID: <515286.patch.52c8e469c10a@nixpkgs.nixlore.dev>
In-Reply-To: <515286@nixpkgs.nixlore.dev>
References: <515286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515286/commits/52c8e469c10ac95cc367b3b6cadc42ef19b8c6ee
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both tests bind UDP 48899 in a daemon thread without SO_REUSEADDR,
so they race each other and sometimes segfault Python on shutdown.
---
 pkgs/development/python-modules/pyads/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pyads/default.nix b/pkgs/development/python-modules/pyads/default.nix
index 6b1e06cf6669..bf6f8dedc8b1 100644
--- a/pkgs/development/python-modules/pyads/default.nix
+++ b/pkgs/development/python-modules/pyads/default.nix
@@ -44,6 +44,12 @@ buildPythonPackage rec {
   # Test suite has port reuse races and UDP timing issues on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  disabledTests = [
+    # Race over UDP 48899 (no SO_REUSEADDR), occasionally segfaulting on shutdown
+    "test_correct_route"
+    "test_get_ams"
+  ];
+
   pythonImportsCheck = [ "pyads" ];
 
   passthru.updateScript = nix-update-script {
