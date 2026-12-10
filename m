From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] nixos/test-driver: type-check both platforms on every build
Date: Thu, 10 Dec 2026 02:44:16 +0000
Message-ID: <600131.patch.9fb4283e9297@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/9fb4283e92973dbdf4e2ae2ca326b16735205aa7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/lib/test-driver/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 19f988ba87b4..f3f2eb6212af 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -106,9 +106,13 @@ buildPythonApplication {
   checkPhase = ''
     echo -e "\x1b[32m## run tests\x1b[0m"
     pytest --doctest-modules -p no:cacheprovider test_driver tests
-    echo -e "\x1b[32m## run ty\x1b[0m"
-    # Installation adds the driver to PYTHONPATH; keep ty imports in the source tree.
-    PYTHONPATH=".:$PYTHONPATH" ty check --error-on-warning test_driver extract-docstrings.py
+    # Check both host platforms so platform guards cannot hide errors on the builder.
+    for platform in linux darwin; do
+      echo -e "\x1b[32m## run ty ($platform)\x1b[0m"
+      # Installation adds the driver to PYTHONPATH; keep ty imports in the source tree.
+      PYTHONPATH=".:$PYTHONPATH" ty check --python-platform "$platform" \
+        --error-on-warning test_driver extract-docstrings.py
+    done
     echo -e "\x1b[32m## run ruff check\x1b[0m"
     ruff check .
     echo -e "\x1b[32m## run ruff format\x1b[0m"
