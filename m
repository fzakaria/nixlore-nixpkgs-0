From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/37] nixos/test-driver: show all lines of container journal
Date: Thu, 08 Jan 2026 15:42:04 +0000
Message-ID: <478109.patch.99884696cc38@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109/commits/99884696cc385e8856038abf186ad367a0f76d47
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/machine/__init__.py   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 664b2aae3906..6a5af7881332 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1534,7 +1534,16 @@ class NspawnMachine(BaseMachine):
         # Using a loop here handles cases where journalctl might exit unexpectedly
         while self.process.poll() is None:  # While the container is still running
             with subprocess.Popen(
-                ["journalctl", "-f", "-D", journal_path, "-o", "short-monotonic"],
+                [
+                    "journalctl",
+                    "-f",
+                    "-D",
+                    journal_path,
+                    "--lines",
+                    "all",
+                    "-o",
+                    "short-monotonic",
+                ],
                 stdout=subprocess.PIPE,
                 stderr=subprocess.STDOUT,
                 text=True,
