From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium: add update script
Date: Fri, 08 May 2026 20:50:35 +0000
Message-ID: <516912.rc3211267648@nixpkgs.nixlore.dev>
In-Reply-To: <516912.rc3209890192@nixpkgs.nixlore.dev>
References: <516912@nixpkgs.nixlore.dev> <516912.rc3209890192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516912#discussion_r3211267648
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
> @@ -98,6 +102,21 @@ stdenv.mkDerivation rec {
> [...]
> +      runtimeInputs = [
> +        curl
> +        yq
> +        common-updater-scripts
> +      ];
> +      text = ''
> +        version="$(curl -s https://updater.osmium.chat/alpha-linux.yml | yq .version)"
> +        update-source-version osmium "${version}"

i skimmed `pkgs/common-updater/scripts/update-source-version`, it seems to be the case :+1:
