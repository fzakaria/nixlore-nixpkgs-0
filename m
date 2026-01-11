From: "lvanasse" <lvanasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sun, 11 Jan 2026 14:47:59 +0000
Message-ID: <478786.rc2679655213@nixpkgs.nixlore.dev>
In-Reply-To: <478786.rc2679003326@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev> <478786.rc2679003326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#discussion_r2679655213
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +          libXtst
> +          webkitgtk_4_1
> +          zlib
> +        ]
> +      } \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
> +      --set-default GDK_BACKEND x11 \
> +      --add-flags "-configuration \$HOME/.tracecompass/${version}/configuration"

Decided to go with an approach that uses the --run and replace the config folder only if there's none, but made sure that the substitution happens correctly at runtime and when evaluating with Nix.
