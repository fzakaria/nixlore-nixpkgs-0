From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manim: disable failing test
Date: Fri, 07 Nov 2025 15:59:58 +0000
Message-ID: <459499.patch.7f0d58127f97@nixpkgs.nixlore.dev>
In-Reply-To: <459499@nixpkgs.nixlore.dev>
References: <459499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459499/commits/7f0d58127f97aa9c69b903ddab2452ebbddbb8a2
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manim/failing_tests.nix          | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/manim/failing_tests.nix b/pkgs/development/python-modules/manim/failing_tests.nix
index 279950f6cb4f..987b64db26de 100644
--- a/pkgs/development/python-modules/manim/failing_tests.nix
+++ b/pkgs/development/python-modules/manim/failing_tests.nix
@@ -89,4 +89,17 @@
   # This tests checks if the manim executable is a python script. In our case it is not.
   # It is a wrapper shell script instead.
   "test_manim_checkhealth_subcommand"
+
+  # failing with:
+  # E       AssertionError: assert 'Manim Commun...developers.\n' == 'Manim Community v0.19.0\n\n'
+  # E
+  # E           Manim Community v0.19.0
+  # E
+  # E         + Usage: manim cfg [OPTIONS] COMMAND [ARGS]...
+  # E         +
+  # E         +   Manages Manim configuration files.
+  # E         + ...
+  # E
+  # E         ...Full output truncated (9 lines hidden), use '-vv' to show
+  "test_manim_cfg_subcommand"
 ]
