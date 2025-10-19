From: "Marcelo Lima" <m-lima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flood: add runDir option
Date: Sun, 19 Oct 2025 15:23:51 +0000
Message-ID: <453550.patch.5f51c3c358e1@nixpkgs.nixlore.dev>
In-Reply-To: <453550@nixpkgs.nixlore.dev>
References: <453550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453550/commits/5f51c3c358e11d28b521acab550b18d08955b5d0
X-GitHub-Login: m-lima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/flood.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
index 658ce55939f6..332df5f018d4 100644
--- a/nixos/modules/services/torrent/flood.nix
+++ b/nixos/modules/services/torrent/flood.nix
@@ -30,6 +30,13 @@ in
       default = "localhost";
       example = "::";
     };
+    stateDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/flood";
+      description = ''
+        The directory where flood stores its data files.
+      '';
+    };
     extraArgs = lib.mkOption {
       type = with lib.types; listOf str;
       description = "Extra arguments passed to `flood`.";
@@ -56,7 +63,7 @@ in
             cfg.host
             "--port"
             (toString cfg.port)
-            "--rundir=/var/lib/flood"
+            "--rundir=${cfg.stateDir}"
           ]
           ++ cfg.extraArgs
         );
