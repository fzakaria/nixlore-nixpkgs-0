From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard-networkd: fix 'cannot find device' error
Date: Sun, 03 Aug 2025 21:17:58 +0000
Message-ID: <430762.patch.e338c7b8dc84@nixpkgs.nixlore.dev>
In-Reply-To: <430762@nixpkgs.nixlore.dev>
References: <430762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430762/commits/e338c7b8dc84e4f91a991d22506c3809a1dfec86
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some situations, the dynamic refresh can fail to bring up the
wireguard interface. If that happens, all subsequent refresh attempts
will fail because the 'ip link delete' command fails with "Cannot find
device". If this happens, we now proceed with the networkctl reload
anyway.
---
 nixos/modules/services/networking/wireguard-networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index be069328c66f..0dc9f5b8d91c 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -105,7 +105,7 @@ let
       # See: https://github.com/systemd/systemd/issues/9911
       # This hack does the job but takes down the whole interface to do it.
       script = ''
-        ip link delete ${name}
+        ip link delete ${name} || :
         networkctl reload
       '';
     };
