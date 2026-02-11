From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: build with -D QEMU_PV_VARS=TRUE
Date: Wed, 11 Feb 2026 19:15:00 +0000
Message-ID: <489505.patch.e07ea938d06b@nixpkgs.nixlore.dev>
In-Reply-To: <489505@nixpkgs.nixlore.dev>
References: <489505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489505/commits/e07ea938d06b24daa637ba4f91e41ab28bc2216d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 9030799195bb..f440c5e6751c 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -142,6 +142,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
   buildFlags =
     # IPv6 has no reason to be disabled.
     [ "-D NETWORK_IP6_ENABLE=TRUE" ]
+    ++ [ "-D QEMU_PV_VARS=TRUE" ]
     ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
     ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
     ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
