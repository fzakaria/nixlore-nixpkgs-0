From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add `doc` output
Date: Sun, 02 Aug 2026 00:18:24 +0000
Message-ID: <546883.rc3696994014@nixpkgs.nixlore.dev>
In-Reply-To: <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
References: <546883@nixpkgs.nixlore.dev> <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546883#discussion_r3696994014
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -646,15 +651,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ${lib.optionalString (
> -      !buildLibsOnly
> -    ) "$out/bin/udevadm verify --resolve-names=late --no-style $out/lib/udev/rules.d"}
> -
> +    if [ -e $out/share/doc ] ; then
> +      echo "error: share/doc found in 'out' output (should be in 'doc')"
> +      false
> +    fi

Please remove. We don't typically do this in Nixpkgs.
