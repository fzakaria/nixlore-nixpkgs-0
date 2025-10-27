From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: fix broken build
Date: Mon, 27 Oct 2025 11:56:00 +0000
Message-ID: <456173.patch.f23271dffb78@nixpkgs.nixlore.dev>
In-Reply-To: <456173@nixpkgs.nixlore.dev>
References: <456173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456173/commits/f23271dffb78251b84896b80cff5218492280b89
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the expression looks for the test path `test__utils.py` which doesn't exist. This broke with adc035fad24bb95976859816f69dc3d2f239bfd6
---
 pkgs/tools/audio/beets/builtin-plugins.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index 21b949affbb4..e7ace673f8f4 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -180,5 +180,7 @@
   _typing = {
     testPaths = [ ];
   };
-  _utils = { };
+  _utils = {
+    testPaths = [ "test/plugins/utils" ];
+  };
 }
