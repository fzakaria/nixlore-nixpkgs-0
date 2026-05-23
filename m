From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brscan5: fix pkg and nixos module
Date: Sat, 23 May 2026 13:30:38 +0000
Message-ID: <523273.rc3292850151@nixpkgs.nixlore.dev>
In-Reply-To: <523273.patch.90c3d4d81418@nixpkgs.nixlore.dev>
References: <523273@nixpkgs.nixlore.dev> <523273.patch.90c3d4d81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523273#discussion_r3292850151
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
> @@ -58,17 +58,17 @@ stdenv.mkDerivation {
> [...]
>      export NIX_REDIRECTS="/etc/opt/brother/scanner/brscan5/=$TARGET_DIR/"
> -
>      printf '${addAllNetDev netDevices}\n'
> -
>      ${addAllNetDev netDevices}
> +
> +    mkdir -p "$out/etc/opt/brother/scanner/brscan5"
> +    mv -T "$TARGET_DIR" "$out/etc/opt/brother/scanner/brscan5"

I don't see what this tmp juggling is doing. Was there something wrong with how it was before?
