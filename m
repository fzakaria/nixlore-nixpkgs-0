From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Wed, 18 Nov 2026 19:11:10 +0000
Message-ID: <456982.rc4619393625@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4597475315@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4597475315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4619393625
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "NTFS/FAT parser for digital forensics & incident response";
> +    # vsc_mount requires llfuse, which has been removed from nixpkgs as it
> +    # depends on the unmaintained fuse2. Shadow copy mounting is unavailable.
> +    homepage = "https://github.com/msuhanov/dfir_ntfs";

I opened an issue at upstream https://github.com/msuhanov/dfir_ntfs/issues/15 and added a postInstall hook, which removes `vsc_mount` and mentions the upstream issue.

I personally believe this package is valuable without `vsc_mount`, since ntfs parsing is the main selling point of dfir_ntfs and vsc functionality seems more like an addon.
