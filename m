From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 14:19:32 +0000
Message-ID: <483843.rc2727793754@nixpkgs.nixlore.dev>
In-Reply-To: <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev> <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#discussion_r2727793754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -36,9 +37,9 @@ buildBazelPackage rec {
>    ];
>  
>    buildInputs = [
> -    ibus
>      qt6.qtbase
> -  ];
> +  ]
> +  ++ (lib.optional withIbus ibus);

```suggestion
  ++ lib.optional withIbus ibus;
```
