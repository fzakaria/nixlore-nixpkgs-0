From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Thu, 09 Oct 2025 17:12:32 +0000
Message-ID: <440513.rc2417425174@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2404262037@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2404262037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2417425174
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/otterwiki.nix b/nixos/modules/services/web-apps/otterwiki.nix
> @@ -0,0 +1,167 @@
> [...]
> +            echo -n "SECRET_KEY='"
> +            cat /dev/urandom | head -c128 | tr -dc A-Za-z0-9
> +            echo "'"
> +          ) > ${lib.escapeShellArg (secretKeyFile inst)}
> +        fi
> +
> +        # init wiki repo
> +        if [[ ! -d ${lib.escapeShellArg inst.repository} ]]; then

Added the `mkdir` :+1: 
I prefer that to the bind mount because the user migth already be using mount points themselves (which is my case).
