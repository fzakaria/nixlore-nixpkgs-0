From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:17:28 +0000
Message-ID: <461881.rc3328990707@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328990707
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  inherit (polymc) version meta;
> +
> +  paths = [ polymc ];
> +  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
> +  buildInputs = with kdePackages; [
> +    qtbase
> +    qtwayland
> +  ];

Gate `qtwayland` to Linux here too.

```suggestion
  buildInputs = [
    kdePackages.qtbase
  ]
  ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
```
