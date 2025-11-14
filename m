From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 21:34:59 +0000
Message-ID: <461637.rc2529011711@nixpkgs.nixlore.dev>
In-Reply-To: <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev> <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#discussion_r2529011711
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
> @@ -1,16 +1,61 @@
> [...]
> +    echo ""
> +    echo "Don't forget to re-generate the ruby-packages.nix nix from scratch for the proper report once the minimum required set of pins is known!"
> +    echo ""
> +    ) >&2
> +    exit 1
> +  fi
> +
> +  (

Nit: `()` runs the commands inside in a subshell, which shouldn't be necessary here. `{}` would instead just group the commands, for a small speed-up.
