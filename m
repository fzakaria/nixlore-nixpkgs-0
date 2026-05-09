From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ecwolf: update source and meta
Date: Sat, 09 May 2026 21:00:14 +0000
Message-ID: <513217.rc3213885157@nixpkgs.nixlore.dev>
In-Reply-To: <513217.rc3208780143@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev> <513217.rc3208780143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217#discussion_r3213885157
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
> @@ -59,51 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            execl(nix_update_path, nix_update_path, '--version', latest_version)
> -          '';
> -    in
> -    [
> -      updateScriptPkg
> -      (lib.getExe nix-update)
> -    ];
> +  passthru.updateScript = nix-update-script { };

Thanks for the thorough investigation and explanation. Keeping the existing script is good, but it would be nice to use `nix-update-script`, since it's pretty elegant. I'll open an issue upstream.
