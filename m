From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: assert that `extraVeth` names aren't too long
Date: Fri, 28 Aug 2026 21:10:17 +0000
Message-ID: <557511.patch.c34f37f4babb@nixpkgs.nixlore.dev>
In-Reply-To: <557511@nixpkgs.nixlore.dev>
References: <557511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557511/commits/c34f37f4babb8a88fa478874c2ee5dd318deea93
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index dc53276edacd..f6a2f7b85435 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -637,6 +637,12 @@ in
                                       Names containing underscores are not allowed in nixos-containers. Please rename the container '${name}'
                                     '';
                                   }
+                                  {
+                                    assertion = lib.all (name: (lib.stringLength name) <= 15) (lib.attrNames config.extraVeths);
+                                    message = ''
+                                      veth interface names over 15 characters are not allowed in Linux.
+                                    '';
+                                  }
                                 ];
                               };
                             };
