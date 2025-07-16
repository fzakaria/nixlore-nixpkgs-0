From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: refresh failing tests list
Date: Wed, 16 Jul 2025 20:44:20 +0000
Message-ID: <425908.patch.6457af125a8e@nixpkgs.nixlore.dev>
In-Reply-To: <425908@nixpkgs.nixlore.dev>
References: <425908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425908/commits/6457af125a8ec29fc19d76a526248c070b2354ff
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason using the full path in the `disabledTests` list:

test/plugins/test_embedart.py::EmbedartCliTest::test_reject_different_art

Did not disable the test. It could be that the tests this commit
removed, also were not really disabled.
---
 pkgs/tools/audio/beets/common.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index e12817b0cc7c..d342770abe2a 100644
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
