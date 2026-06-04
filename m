From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 04 Jun 2026 16:20:15 +0000
Message-ID: <527753.rc3357429665@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3352290206@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3352290206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3357429665
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,180 @@
> [...]
> +    echo "${resultArray[0]}"
> +  elif [[ ${#resultArray[@]} -eq 0 ]]; then
> +    echo ""
> +  else
> +    echo "installIconsHook: ERROR found more than one icon"
> +    echo "installIconsHook: disambiguate with attribute set \`iconsToInstall\`"
> +    echo "${resultArray[@]/%/$'\n'}"
> +    exit 1

IMO the stdenv logging functions are not very good; I do not use them on purpose.
