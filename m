From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] nixosTests.mpd: squash defaultCfg into defaultMpdCfg
Date: Thu, 30 Oct 2025 13:12:48 +0000
Message-ID: <456989.patch.7a16232be9c3@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/7a16232be9c3b31dd7405832df4984c356ab5d9b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index c5144c900cb2..347bcff1b829 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -9,20 +9,11 @@ let
     meta.license = lib.licenses.cc-by-sa-40;
   };
 
-  defaultCfg = rec {
+  defaultMpdCfg = rec {
     user = "mpd";
     group = "mpd";
     dataDir = "/var/lib/mpd";
     musicDirectory = "${dataDir}/music";
-  };
-
-  defaultMpdCfg = {
-    inherit (defaultCfg)
-      dataDir
-      musicDirectory
-      user
-      group
-      ;
     enable = true;
   };
 
