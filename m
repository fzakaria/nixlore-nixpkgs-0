From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beets: refresh failing tests list
Date: Wed, 16 Jul 2025 04:58:14 +0000
Message-ID: <425684.patch.d56b67d2c1c5@nixpkgs.nixlore.dev>
In-Reply-To: <425684@nixpkgs.nixlore.dev>
References: <425684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425684/commits/d56b67d2c1c51736cb792396c6be90b90baa77c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason using the full path in the `disabledTests` list:

test/plugins/test_embedart.py::EmbedartCliTest::test_reject_different_art

Did not disable the test. It could be that the tests this commit
removed, also were not really disabled.

(cherry picked from commit 6457af125a8ec29fc19d76a526248c070b2354ff)
---
 pkgs/tools/audio/beets/common.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index c914a44ef616..0fd7813d9a3a 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -172,10 +172,8 @@ python3Packages.buildPythonApplication {
       "test/plugins/test_player.py"
     ];
   disabledTests = disabledTests ++ [
-    # beets.ui.UserError: unknown command 'autobpm'
-    "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
-    # AssertionError: assert 0 == 117
-    "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
+    # https://github.com/beetbox/beets/issues/5880
+    "test_reject_different_art"
   ];
 
   # Perform extra "sanity checks", before running pytest tests.
