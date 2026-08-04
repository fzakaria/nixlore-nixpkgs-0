From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/quake3-server: use lib.getExe'
Date: Tue, 04 Aug 2026 06:59:45 +0000
Message-ID: <549043.patch.b134e4fcac56@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/b134e4fcac56b64a62351dcfaa56ff10285b632e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/quake3-server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index a57535c88a3a..5b08e1877b82 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -171,9 +171,9 @@ in
           ReadOnlyPaths = if baseq3InStore then home else cfg.baseq3;
           ExecStartPre = optionalString (
             !baseq3InStore
-          ) "+${pkgs.coreutils}/bin/cp ${configFile} ${cfg.baseq3}/.q3a/baseq3/nix.cfg";
+          ) "+${lib.getExe' pkgs.coreutils "cp"} ${configFile} ${cfg.baseq3}/.q3a/baseq3/nix.cfg";
 
-          ExecStart = "${cfg.package}/bin/ioq3ded +exec nix.cfg";
+          ExecStart = "${lib.getExe' cfg.package "ioq3ded"} +exec nix.cfg";
         };
       };
     };
