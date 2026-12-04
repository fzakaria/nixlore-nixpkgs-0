From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitterentropy-rngd: fix LimitMEMLOCK override
Date: Fri, 04 Dec 2026 23:06:40 +0000
Message-ID: <597711.patch.b4ba978e494f@nixpkgs.nixlore.dev>
In-Reply-To: <597711@nixpkgs.nixlore.dev>
References: <597711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597711/commits/b4ba978e494fdb2ef7b1143b76f302f6cd0cf4dc
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LimitMEMLOCK= takes a single value. The previous list form generated
both LimitMEMLOCK= and LimitMEMLOCK=<limit> in the drop-in, which causes
systemd to log "Failed to parse LimitMEMLOCK=, ignoring: Invalid
argument". It also caused conflicting definitions from other modules to
merge silently instead of erroring.
---
 nixos/modules/services/security/jitterentropy-rngd.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/jitterentropy-rngd.nix b/nixos/modules/services/security/jitterentropy-rngd.nix
index 71e1c183b2d8..21754873d9a7 100644
--- a/nixos/modules/services/security/jitterentropy-rngd.nix
+++ b/nixos/modules/services/security/jitterentropy-rngd.nix
@@ -61,12 +61,7 @@ in
           # use service from package with our configured args
           "${cfg.package}/bin/jitterentropy-rngd ${args}"
         ];
-        LimitMEMLOCK = [
-          # clear old setting from built-in service file
-          ""
-          # use service from package with our configured limit
-          "${cfg.memlockLimit}"
-        ];
+        LimitMEMLOCK = cfg.memlockLimit;
       };
     };
 
