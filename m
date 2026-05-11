From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: add xxd to build dependencies
Date: Mon, 11 May 2026 09:17:49 +0000
Message-ID: <518984.patch.dd61a960feef@nixpkgs.nixlore.dev>
In-Reply-To: <518984@nixpkgs.nixlore.dev>
References: <518984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518984/commits/dd61a960feef8f76e41625d52c0574f4d9b27ef3
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed by the filechk_defaultenv.h rule.
---
 pkgs/misc/uboot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 404191d92372..34e3019a8588 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -19,6 +19,7 @@
   which,
   python3,
   perl,
+  xxd,
   armTrustedFirmwareAllwinner,
   armTrustedFirmwareAllwinnerH6,
   armTrustedFirmwareAllwinnerH616,
@@ -98,6 +99,7 @@ let
           swig
           which # for scripts/dtc-version.sh
           perl # for oid build (secureboot)
+          xxd # for filechk_defaultenv.h rule
         ]
         ++ lib.optionals (!crossTools) toolsDeps
         ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]; # sw_vers command is needed on darwin
