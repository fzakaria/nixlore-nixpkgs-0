From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-fanctrl: temp can be float
Date: Mon, 08 Jun 2026 11:59:45 +0000
Message-ID: <529496.patch.ee30e867e58d@nixpkgs.nixlore.dev>
In-Reply-To: <529496@nixpkgs.nixlore.dev>
References: <529496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529496/commits/ee30e867e58d4da08aae2c48cd0b94451a597f4c
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 01df7ae3fb5f..9163e743aeaa 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -71,7 +71,7 @@ in
                       lib.types.submodule {
                         options = {
                           temp = lib.mkOption {
-                            type = lib.types.int;
+                            type = lib.types.either lib.types.float lib.types.int;
                             default = 0;
                             description = "Temperature in °C at which the fan speed should be changed";
                           };
