From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: show config.system.nixos.distroName value in menu
Date: Sun, 05 Apr 2026 10:58:10 +0000
Message-ID: <506539.rc3036720385@nixpkgs.nixlore.dev>
In-Reply-To: <506539.rc3036704690@nixpkgs.nixlore.dev>
References: <506539@nixpkgs.nixlore.dev> <506539.rc3036704690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506539#discussion_r3036720385
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -432,6 +432,7 @@ in
>            replacements = {
>              python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
>              configPath = limineInstallConfig;
> +            inherit (config.system.nixos) distroName;

> is the substitution approach is better and more type safe than the current json based approach for passing config values?

@JohnRTitor Now I think about this, it's probably possible to break the script when the distroName has some weird escape characters. I'm pretty sure the substitution approach would break in such cases. How well does the JSON approach handle string escaping?
