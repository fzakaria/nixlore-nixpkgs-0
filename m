From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/quake3-server: fix execution in non-writeable store path
Date: Tue, 04 Aug 2026 06:59:48 +0000
Message-ID: <549043.patch.f0d0d93187fe@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/f0d0d93187fed4dacc8d115a7210bf1b2ccdf908
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/quake3-server.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index e1346097ec68..6339beb3a2e5 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -162,8 +162,10 @@ in
           ExecStartPre = optionalString (
             !baseq3InStore
           ) "+${lib.getExe' pkgs.coreutils "cp"} ${configFile} ${cfg.baseq3}/.q3a/baseq3/nix.cfg";
+          ExecStart = "${lib.getExe' cfg.package "ioq3ded"} +set fs_homepath ${
+            if baseq3InStore then home else cfg.baseq3
+          }/.q3a +exec nix.cfg";
 
-          ExecStart = "${lib.getExe' cfg.package "ioq3ded"} +exec nix.cfg";
         };
       };
     };
