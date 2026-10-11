From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pinchflat: extend TimeoutStartSec so migrations have more time
Date: Sun, 11 Oct 2026 23:18:22 +0000
Message-ID: <573009.patch.940b48c64374@nixpkgs.nixlore.dev>
In-Reply-To: <573009@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009/commits/940b48c643749a5debd843ae4b0b0a62e8d7a6db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pinchflat.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
index 46e0abcef5fb..f71763676c47 100644
--- a/nixos/modules/services/misc/pinchflat.nix
+++ b/nixos/modules/services/misc/pinchflat.nix
@@ -166,6 +166,9 @@ in
         ExecStartPre = "${lib.getExe' cfg.package "migrate"}";
         ExecStart = "${getExe cfg.package} start";
         Restart = "on-failure";
+
+        # give enough time for migrations to run
+        TimeoutStartSec = "600s";
       };
     };
 
