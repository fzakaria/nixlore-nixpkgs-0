From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice-cn: fix update script, update version
Date: Thu, 29 Jan 2026 00:36:49 +0000
Message-ID: <484789.rc2739231517@nixpkgs.nixlore.dev>
In-Reply-To: <484789.patch.88e38124f7fe@nixpkgs.nixlore.dev>
References: <484789@nixpkgs.nixlore.dev> <484789.patch.88e38124f7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484789#discussion_r2739231517
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-cn/update.sh b/pkgs/by-name/wp/wpsoffice-cn/update.sh
> @@ -29,7 +29,8 @@ linux_amd64_hash=$(nix --extra-experimental-features nix-command hash convert --
>  darwin_amd64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_amd64_hash")
>  darwin_arm64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_arm64_hash")
> 
> -cat > sources.nix << EOF
> +script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"

I suggest entering the working directory at the beginning, for your information, https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/qq/qq/update.sh#L6
