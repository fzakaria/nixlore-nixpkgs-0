From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecosmic: init at 0.1-unstable-2026-01-21
Date: Mon, 23 Feb 2026 19:09:20 +0000
Message-ID: <493054.rc2842589015@nixpkgs.nixlore.dev>
In-Reply-To: <493054.rc2839103605@nixpkgs.nixlore.dev>
References: <493054@nixpkgs.nixlore.dev> <493054.rc2839103605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493054#discussion_r2842589015
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      ${lib.getExe' common-updater-scripts "update-source-version"} \
> +        cutecosmic.sources.corrosion \
> +        "$tag" \
> +        --source-key=out \
> +        --version-key=rev \
> +        --file=${lib.escapeShellArg (toString ./.) + "/package.nix"}
> +    '';

My goal was to use the same `corrosion` version as it is used in cutecosmic's sources, to avoid potential version mismatches on some rogue updates that would change only `corrosion`.

It's not possible to do that with `--subpackage` argument, as `nix-update` doesn't update the version of a subpackage. it only updates the hash of a "subpackage". see [`webui` subpackage in `beshel`](https://github.com/NixOS/nixpkgs/blob/c4447f6337b11b30be0ae6564cfab881a89f1ee4/pkgs/by-name/be/beszel/package.nix), [`libgowm` subpackage in `nchat`](https://github.com/NixOS/nixpkgs/blob/c4447f6337b11b30be0ae6564cfab881a89f1ee4/pkgs/by-name/nc/nchat/package.nix) or [multiple subpackages in `amnezia-vpn`](https://github.com/NixOS/nixpkgs/blob/c4447f6337b11b30be0ae6564cfab881a89f1ee4/pkgs/by-name/am/amnezia-vpn/package.nix).

Even if `--subpackage` updated the version, It would update to the latest version presented by `corrosion` sources. (as of writing, it is [v0.6.1](https://github.com/corrosion-rs/corrosion/releases/tag/v0.6.1), and cutecosmic sources still mention v0.5.2).

`kaldi` package uses similar pattern that I used here, except I didn't use `_experimental-update-script-combinators.sequence` because, as the name suggests, it's experimental.
https://github.com/NixOS/nixpkgs/blob/c4447f6337b11b30be0ae6564cfab881a89f1ee4/pkgs/by-name/ka/kaldi/package.nix#L69-L99
