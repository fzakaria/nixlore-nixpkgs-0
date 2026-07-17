From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] nixos/test-driver: resolve ty imports from the checked sources
Date: Fri, 17 Jul 2026 22:48:52 +0000
Message-ID: <543078.patch.11b68c8a87cb@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/11b68c8a87cbd1bda59bd7933f78fff0c1b55337
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks run after installation, which adds the installed driver to
PYTHONPATH. ty checks local source files but imports the installed copy.
The new VNC helper exposes this mismatch. NspawnVnc(self, ...) fails
with:

  Expected `NspawnMachine`, found `Self@start`

Prepend the source directory to PYTHONPATH for ty so checked files and
imports use the same copy of NspawnMachine.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 nixos/lib/test-driver/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index a18aebc44e5a..ad3a877e07a5 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -83,7 +83,8 @@ buildPythonApplication {
 
   checkPhase = ''
     echo -e "\x1b[32m## run ty\x1b[0m"
-    ty check --error-on-warning test_driver extract-docstrings.py
+    # Installation adds the driver to PYTHONPATH; keep ty imports in the source tree.
+    PYTHONPATH=".:$PYTHONPATH" ty check --error-on-warning test_driver extract-docstrings.py
     echo -e "\x1b[32m## run ruff check\x1b[0m"
     ruff check .
     echo -e "\x1b[32m## run ruff format\x1b[0m"
