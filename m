From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tests: Use autoFormat
Date: Sun, 24 Aug 2025 19:12:42 +0000
Message-ID: <434312.rc2296774892@nixpkgs.nixlore.dev>
In-Reply-To: <434312.rc2296771412@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev> <434312.rc2296771412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312#discussion_r2296774892
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
> @@ -24,14 +24,17 @@
> [...]
> -      virtualisation.emptyDiskImages = [ 4096 ];
> -      boot.initrd.postDeviceCommands = ''
> -        ${pkgs.dosfstools}/bin/mkfs.vfat -n EFISYS /dev/vdb
> -      '';
> +      virtualisation.emptyDiskImages = [
> +        {
> +          size = 4096;
> +          driveConfig.deviceExtraOpts.serial = "EFISYS";

actually, it's not even an ESP at all. I'm just going to rename it to match the purpose of the test.
