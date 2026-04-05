From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: show config.system.nixos.distroName value in menu
Date: Sun, 05 Apr 2026 12:07:53 +0000
Message-ID: <506539.rc3036785988@nixpkgs.nixlore.dev>
In-Reply-To: <506539.rc3036704690@nixpkgs.nixlore.dev>
References: <506539@nixpkgs.nixlore.dev> <506539.rc3036704690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506539#discussion_r3036785988
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -432,6 +432,7 @@ in
>            replacements = {
>              python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
>              configPath = limineInstallConfig;
> +            inherit (config.system.nixos) distroName;

Hmm, indeed, after reading some more context of the install script I do agree that using the JSON config would probably be better. Sorry, didn't catch this.
