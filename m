From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:35:27 +0000
Message-ID: <491086.rc2864137338@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2864072031@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2864072031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864137338
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,58 @@
> [...]
> +    nix
> +  ];
> +  text = ''
> +    pname="''${UPDATE_NIX_PNAME:-pana}"
> +
> +    get_version() {
> +      nix eval --raw --file . "$pname.version"
> +    }

I'd rather keep it inside the function because in looks much clearer in instance like this:

```
old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
```
