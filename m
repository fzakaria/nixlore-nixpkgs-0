From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Tue, 21 Oct 2025 16:04:51 +0000
Message-ID: <453976.rc2448893531@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2448893531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  preCheck = ''
> +    TYPESENSE_API_KEY="xyz" \
> +    TYPESENSE_DATA_DIR="$(mktemp -d)" \
> +    typesense-server &
> +    # Wait for typesense to finish starting.
> +    timeout 20 bash -c 'while [[ \
> +        "$(curl -s -o /dev/null -w '''%{http_code}''' localhost:8108/health)" != "200" \

You can probably simplify this using `curl -f`.
