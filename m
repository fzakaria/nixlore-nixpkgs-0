From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.viser: just one more disabled test
Date: Wed, 29 Apr 2026 23:00:02 +0000
Message-ID: <514883.patch.b1adeb7a381c@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/b1adeb7a381c67872fb9bf1bbb6370af4e8c3ce1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 1c8b1b9a2c76..8a24fecbd8b6 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -160,6 +160,10 @@ buildPythonPackage (finalAttrs: {
     # assert 0 != 0
     # (only when xdist)
     "test_server_port_is_freed"
+
+    # counts ffmpeg pids, can be confused when
+    # building multiple times this package in parallel
+    "test_process_termination"
   ];
 
   pythonImportsCheck = [
