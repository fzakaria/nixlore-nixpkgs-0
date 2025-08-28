From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildArmTrustedFirmware: use lib.extendMkDerivation
Date: Thu, 28 Aug 2025 09:08:07 +0000
Message-ID: <437813.rc2306762724@nixpkgs.nixlore.dev>
In-Reply-To: <437813.patch.1898fb4be4cc@nixpkgs.nixlore.dev>
References: <437813@nixpkgs.nixlore.dev> <437813.patch.1898fb4be4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437813#discussion_r2306762724
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -1,134 +1,17 @@
> [...]
> -  inherit buildArmTrustedFirmware;
> -
>    armTrustedFirmwareTools = buildArmTrustedFirmware {
> -    # Normally, arm-trusted-firmware builds the build tools for buildPlatform
> -    # using CC_FOR_BUILD (or as it calls it HOSTCC). Since want to build them
> -    # for the hostPlatform here, we trick it by overriding the HOSTCC setting
> -    # and, to be safe, remove CC_FOR_BUILD from the environment.
> -    depsBuildBuild = [ ];

For the record, I don't understand what about this PR allows this to be removed. Out of curiosity, I did check out this PR and confirmed that adding/removing this line has no effect on the value of `nix eval .#armTrustedFirmwareTools`, so it seems to work.
