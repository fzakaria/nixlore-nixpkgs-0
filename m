From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 05 Oct 2025 04:00:51 +0000
Message-ID: <440513.rc2404262037@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2404262037
X-GitHub-Login: h7x4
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

Consider adding an `mkdir -p $(dirname <file>)` for this. Alternatively, bindmount `repository` into `/var/lib/${unit}` and just assume the location for the rest of the service.
