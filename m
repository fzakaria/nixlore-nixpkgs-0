From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: migrate to by-name
Date: Sun, 05 Apr 2026 20:49:31 +0000
Message-ID: <506355.rc3037339265@nixpkgs.nixlore.dev>
In-Reply-To: <506355.patch.0fb4a6fee47c@nixpkgs.nixlore.dev>
References: <506355@nixpkgs.nixlore.dev> <506355.patch.0fb4a6fee47c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506355#discussion_r3037339265
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
> @@ -56,34 +38,40 @@ buildPythonApplication (finalAttrs: {
> [...]
> +      requests
> +      jinja2
> +      python-jose
> +      prometheus-client
> +      shtab
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isLinux hddtemp
> +    ++ [ which ];

```suggestion
    ]
    ++ [ which ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [ hddtemp ]
```
