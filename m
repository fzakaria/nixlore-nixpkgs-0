From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 17:05:50 +0000
Message-ID: <578640.rc4403660850@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4400817604@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4400817604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403660850
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +              cp -r --reflink=auto vendor $out
> +            ''
> +        }
> +
> +        if ! [ "$(ls -A $out)" ]; then
> +          echo "vendor folder is empty, please set 'vendorHash = null;' in your expression"
> +          exit 10
> +        fi

This is reasonable, but to keep the scope of this PR small we can defer this to later work.
