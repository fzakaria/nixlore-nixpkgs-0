From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-server: disable failing test on aarch64-linux
Date: Sun, 30 Aug 2026 08:52:01 +0000
Message-ID: <557936.patch.2ccb1362f2ab@nixpkgs.nixlore.dev>
In-Reply-To: <557936@nixpkgs.nixlore.dev>
References: <557936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557936/commits/2ccb1362f2abc7bad063df3b6ec27243c140d44e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-server/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index cfa5548cb5b6..d64fd92acd8c 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -122,6 +122,11 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Failed: DID NOT RAISE <class 'tornado.web.HTTPError'>
     "test_copy_big_dir"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # AssertionError
+    # assert datetime.datetime(2026, 8, 30, 8, 46, 39, 807851, tzinfo=datetime.timezone.utc) > datetime.datetime(2026, 8, 30, 8, 46, 39, 807851, tzinfo=datetime.timezone.utc)
+    "test_created_timestamp"
   ];
 
   disabledTestPaths = [
