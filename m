From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] nixos/ifstate: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:46 +0000
Message-ID: <573038.patch.6f103ef2668b@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/6f103ef2668bc8d384330b16bb43400b632d5491
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index e25521ad825e..bd389938fa38 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -210,10 +210,6 @@ in
           assertion = cfg.enable;
           message = "If IfState is used in initrd, it should also be used for the stage 2 system (networking.ifstate), as initrd IfState does not clean up the network stack like it was before after execution.";
         }
-        {
-          assertion = config.boot.initrd.systemd.enable;
-          message = "IfState only supports systemd stage one. See `boot.initrd.systemd.enable` option.";
-        }
       ];
 
       environment.etc = {
