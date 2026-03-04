From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: 1.130.1 -> 1.131.1
Date: Wed, 04 Mar 2026 10:54:44 +0000
Message-ID: <495613.rc2883122014@nixpkgs.nixlore.dev>
In-Reply-To: <495613.rc2870439618@nixpkgs.nixlore.dev>
References: <495613@nixpkgs.nixlore.dev> <495613.rc2870439618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495613#discussion_r2883122014
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
> @@ -238,7 +257,16 @@ stdenv.mkDerivation {
> [...]
> +    PATH="${lib.getBin curl}:$PATH"
> +    PATH="${lib.getBin jq}:$PATH"
> +    PATH="${lib.getBin coreutils}:$PATH"
> +    PATH="${lib.getBin nix-update}:$PATH"
> +    version="$(curl https://api.github.com/repos/pulsar-edit/pulsar/releases/latest | jq ".tag_name" -r | tr -d 'v')"
> +    nix-update pkgsCross.gnu64.pulsar --version "$version"
> +    nix-update pkgsCross.aarch64-multiplatform.pulsar --version skip
> +  '';

yes :+1:
