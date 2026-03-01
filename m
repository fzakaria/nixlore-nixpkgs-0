From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/man-db: trigger mandb generation by multi-user.target
Date: Sun, 01 Mar 2026 04:58:27 +0000
Message-ID: <495430.patch.a9bbe999f131@nixpkgs.nixlore.dev>
In-Reply-To: <495430@nixpkgs.nixlore.dev>
References: <495430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495430/commits/a9bbe999f131b6cd2aabed661e6b30e19f06c403
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default.target is an alias[1] to either multi-user.target or
graphical.target.  It makes a bit more sense to trigger mandb
generation by multi-user.target since the generation does not depend
on graphics.

[1]: man bootup
---
 nixos/modules/misc/man-db.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index bd5969770c1f..9fd686c43db1 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -136,7 +136,7 @@ in
             BindReadOnlyPaths = [ "/dev/null:/etc/man_db.conf" ]; # mandb will still read /etc/man_db.conf if it exists, even when setting -C path/to/config.conf
             ProtectSystem = "strict";
           };
-          wantedBy = [ "default.target" ];
+          wantedBy = [ "multi-user.target" ];
         };
       })
     ]
