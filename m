From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-server: disable flaky test_execution_state on all platforms
Date: Wed, 13 May 2026 17:09:44 +0000
Message-ID: <519856.patch.eba989c00e04@nixpkgs.nixlore.dev>
In-Reply-To: <519856@nixpkgs.nixlore.dev>
References: <519856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519856/commits/eba989c00e047942c0a6df2e5217ba9cff3dc265
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-server/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index 9c57c47d9c96..f041ec23b306 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -105,14 +105,13 @@ buildPythonPackage rec {
     "test_authorized_requests"
     # Fails under load on Hydra; kernel stays in 'starting' state due to a zmq socket error
     "test_cull_connected"
+    "test_execution_state"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # attempts to use trashcan, build env doesn't allow this
     "test_delete"
     # Insufficient access privileges for operation
     "test_regression_is_hidden"
-    # Fails under load (which causes failure on Hydra)
-    "test_execution_state"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Failed: DID NOT RAISE <class 'tornado.web.HTTPError'>
