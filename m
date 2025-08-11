From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral_qt: install XDG desktop icon
Date: Mon, 11 Aug 2025 08:46:23 +0000
Message-ID: <432623.rc2266045342@nixpkgs.nixlore.dev>
In-Reply-To: <432623.patch.a6456c1d67f2@nixpkgs.nixlore.dev>
References: <432623@nixpkgs.nixlore.dev> <432623.patch.a6456c1d67f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432623#discussion_r2266045342
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral-qt/default.nix b/pkgs/applications/networking/maestral-qt/default.nix
> @@ -52,6 +52,11 @@ python3.pkgs.buildPythonApplication rec {
>      "--prefix PYTHONPATH : ${makePythonPath [ maestral ]}"
>    ];
>  
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/512x512/apps

You don't need to make the directory when you are using `install -D`:

```
install -Dm444 -t $out/share/icons/hicolor/512x512/apps src/maestral_qt/resources/maestral.png
```
