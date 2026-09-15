From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/netbox: enable ssh backdoor for interactive tests
Date: Tue, 15 Sep 2026 07:16:14 +0000
Message-ID: <563496.patch.fda892a9880e@nixpkgs.nixlore.dev>
In-Reply-To: <563496@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496/commits/fda892a9880eeca65c36566ad6037b8da7051d1b
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/netbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/web-apps/netbox/default.nix b/nixos/tests/web-apps/netbox/default.nix
index f69eb85cf72e..c76be640a66e 100644
--- a/nixos/tests/web-apps/netbox/default.nix
+++ b/nixos/tests/web-apps/netbox/default.nix
@@ -126,6 +126,8 @@ in
     networking.firewall.allowedTCPPorts = [ 80 ];
   };
 
+  interactive.sshBackdoor.enable = true;
+
   testScript =
     let
       changePassword = pkgs.writeText "change-password.py" ''
