From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Wed, 04 Feb 2026 23:24:02 +0000
Message-ID: <483661.rc2766391395@nixpkgs.nixlore.dev>
In-Reply-To: <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2766391395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    "-X"
> +    "main.revision=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    if [ -e "$out/bin/app" ] && [ ! -e "$out/bin/remark42" ]; then
> +      mv "$out/bin/app" "$out/bin/remark42"
> +    fi

```suggestion
    mv "$out/bin/app" "$out/bin/remark42"
```
Either that binary exists or not. If that is required for darwin compatibility, please use a conidition in nix code for that
