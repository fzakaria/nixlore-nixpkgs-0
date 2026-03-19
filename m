From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/82] nixos/test-driver: use long options for journalctl call
Date: Thu, 19 Mar 2026 06:10:35 +0000
Message-ID: <501226.patch.1118384e0eee@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/1118384e0eeefbd918387be865fe139be8a65cfd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/machine/__init__.py   | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 6a5af7881332..81809149a12f 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1536,13 +1536,10 @@ class NspawnMachine(BaseMachine):
             with subprocess.Popen(
                 [
                     "journalctl",
-                    "-f",
-                    "-D",
-                    journal_path,
-                    "--lines",
-                    "all",
-                    "-o",
-                    "short-monotonic",
+                    "--follow",
+                    f"--directory={journal_path}",
+                    "--lines=all",
+                    "--output=short-monotonic",
                 ],
                 stdout=subprocess.PIPE,
                 stderr=subprocess.STDOUT,
