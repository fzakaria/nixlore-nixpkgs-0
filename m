From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/profiles/perlless: remove redundant lessopen default
Date: Wed, 17 Sep 2025 19:27:16 +0000
Message-ID: <443835.patch.07e18d922d13@nixpkgs.nixlore.dev>
In-Reply-To: <443835@nixpkgs.nixlore.dev>
References: <443835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443835/commits/07e18d922d136570f2996684acc093ec75127530
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in 25.05 `programs.less.lessopen.default = null` so no need
to set this in the perlless profile:

  https://github.com/NixOS/nixpkgs/pull/316979
---
 nixos/modules/profiles/perlless.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index c3737ef8a652..0c76742abab1 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -8,7 +8,6 @@
 
   # Random perl remnants
   system.tools.nixos-generate-config.enable = lib.mkDefault false;
-  programs.less.lessopen = lib.mkDefault null;
   boot.loader.grub.enable = lib.mkDefault false;
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
