From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.dask-jobqueue: skip failing test
Date: Sat, 13 Jun 2026 22:24:05 +0000
Message-ID: <531490.patch.f59bd240ac20@nixpkgs.nixlore.dev>
In-Reply-To: <531490@nixpkgs.nixlore.dev>
References: <531490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531490/commits/f59bd240ac20b03c27fe324a1ec9ba756100ecfe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-jobqueue/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dask-jobqueue/default.nix b/pkgs/development/python-modules/dask-jobqueue/default.nix
index 8acf016e74f7..2b94ba936a5d 100644
--- a/pkgs/development/python-modules/dask-jobqueue/default.nix
+++ b/pkgs/development/python-modules/dask-jobqueue/default.nix
@@ -43,6 +43,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # AssertionError: assert 1783413599.053456 < (1783413589.024546 + 10)
+    "test_runner"
+
     # Require some unavailable pytest fixtures
     "test_adapt"
     "test_adaptive"
