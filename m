From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Sat, 15 Nov 2025 03:15:22 +0000
Message-ID: <461637.rc2529496805@nixpkgs.nixlore.dev>
In-Reply-To: <461637.rc2529011711@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev> <461637.rc2529011711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#discussion_r2529496805
X-GitHub-Login: samueldr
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

The speed-up reasoning is unwarranted given this is a single subshell, and not part of any loop.

Though I think it's fair to still go for the non-subshell command list instead.

I also dropped the outermost subshell, which was inherited from the initial script.
