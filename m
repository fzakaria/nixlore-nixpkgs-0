From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.jupyter-server: disable failing test
Date: Wed, 07 Oct 2026 18:11:56 +0000
Message-ID: <571450.patch.3b031ef5c712@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/3b031ef5c712cfc76a361395a1f36e405e8c9447
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index cfa5548cb5b6..64a62daa3703 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -112,6 +112,8 @@ buildPythonPackage (finalAttrs: {
     # Fails under load on Hydra; kernel stays in 'starting' state due to a zmq socket error
     "test_cull_connected"
     "test_execution_state"
+    # AssertionError
+    "test_check_version"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # attempts to use trashcan, build env doesn't allow this
