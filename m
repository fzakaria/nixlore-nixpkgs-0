From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: fix building src FOD
Date: Sun, 11 Jan 2026 01:55:33 +0000
Message-ID: <478900.patch.d69a134a1d7c@nixpkgs.nixlore.dev>
In-Reply-To: <478900@nixpkgs.nixlore.dev>
References: <478900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478900/commits/d69a134a1d7cec9339e93fec6d9d5c839931c147
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point, this FOD failed to build because we have
`allowedRequisites = []`, but the failure mentions that the FOD has a
requisite of itself. Nix already enforces that FODs don't reference
any store paths, so no need for this really.
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 403f8601a2f6..5fc88bc6407f 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -38,7 +38,6 @@ let
             PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
             rm -rf $out/.git
           '';
-          allowedRequisites = [ ];
         };
 
         archives = ./stable.nix;
