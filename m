From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfetch: init at 1.2.1
Date: Fri, 24 Oct 2025 08:33:56 +0000
Message-ID: <454978.rc2459323401@nixpkgs.nixlore.dev>
In-Reply-To: <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
References: <454978@nixpkgs.nixlore.dev> <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454978#discussion_r2459323401
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    with python3Packages;
> +    [
> +      setuptoolsBuildHook
> +      wheel
> +    ]
> +    ++ [
> +      gh
> +    ];

```suggestion
  build-system =  with python3Packages; [ setuptools ];

  makeWrapperArgs = [
    "--prefix PATH : ${
      lib.makeBinPath [
        gh
      ]
    }"
  ];
```
have not tested
