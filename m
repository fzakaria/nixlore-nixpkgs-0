From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 01 Jan 2026 13:20:47 +0000
Message-ID: <471079.rc2656354636@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc2637270964@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc2637270964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2656354636
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
> @@ -0,0 +1,38 @@
> [...]
> +      priority = (ark.meta.priority or lib.meta.defaultPriority) - 1;
> +    };
> +  }
> +  ''
> +    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
> +      --prefix "R_HOME" ":" "${R}/lib/R" \
> +      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE" \
> +  ''

Wow, this work like a charm!
