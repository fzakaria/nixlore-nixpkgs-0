From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] durdraw: init at 0.29.0
Date: Sun, 22 Mar 2026 22:08:13 +0000
Message-ID: <501816.rc2972164855@nixpkgs.nixlore.dev>
In-Reply-To: <501816.patch.c7dfd8291c6e@nixpkgs.nixlore.dev>
References: <501816@nixpkgs.nixlore.dev> <501816.patch.c7dfd8291c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501816#discussion_r2972164855
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--prefix PATH : ${lib.makeBinPath [ ansilove ]}"
> +  ];
> +
> +  nativeCheckInputs =
> +    (with python3Packages; [
> +      pytestCheckHook
> +    ])
> +    ++ [ tzdata ];

```suggestion
  nativeCheckInputs = [
    python3Packages.pytestCheckHook
    tzdata
  ];
```
fancy syntax probably isn't worth it here.
