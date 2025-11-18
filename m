From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Tue, 18 Nov 2025 23:11:54 +0000
Message-ID: <462118.rc2539906807@nixpkgs.nixlore.dev>
In-Reply-To: <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev> <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2539906807
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    # Copy dependencies
> +    cp target/libs/* $out/share/cryptomator-cli/libs/
> +    cp target/mods/* target/cryptomator-cli-*.jar $out/share/cryptomator-cli/mods/
> +
> +    # Copy bash completion script if it exists
> +    if [ -f target/cryptomator-cli_completion.sh ]; then
> +      cp target/cryptomator-cli_completion.sh $out/share/bash-completion/completions/cryptomator-cli
> +    fi

Is it known when it does not exist?

I think we should remove the check and always try to copy it. This way when it changes (eg. upstream moves it to a different file), our build will fail and we will be notified. Otherwise the completion may stop working one day and we won't even know it.
