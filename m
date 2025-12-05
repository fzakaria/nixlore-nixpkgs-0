From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apx: add update script
Date: Fri, 05 Dec 2025 12:18:27 +0000
Message-ID: <467851.rc2592495048@nixpkgs.nixlore.dev>
In-Reply-To: <467851.patch.8fe6ac148007@nixpkgs.nixlore.dev>
References: <467851@nixpkgs.nixlore.dev> <467851.patch.8fe6ac148007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467851#discussion_r2592495048
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -76,6 +80,26 @@ buildGoModule rec {
> [...]
> +    LATEST_CONFIG=$(curl -s https://api.github.com/repos/Vanilla-OS/vanilla-apx-configs/releases/latest | jq -r .tag_name | sed 's/^v//')
> +
> +    echo "Updating versionConfig to $LATEST_CONFIG..."
> +    update-source-version apx "$LATEST_CONFIG" --version-key=versionConfig --source-key=configsSrc
> +
> +    echo "Updating main apx package..."
> +    nix-update apx
> +  '';

How is this different from `nix-update-script`?
