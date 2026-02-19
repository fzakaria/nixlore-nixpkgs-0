From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: to finalAttrs, clean-up
Date: Thu, 19 Feb 2026 21:33:36 +0000
Message-ID: <489542.rc2830273610@nixpkgs.nixlore.dev>
In-Reply-To: <489542.patch.2de7ecb40266@nixpkgs.nixlore.dev>
References: <489542@nixpkgs.nixlore.dev> <489542.patch.2de7ecb40266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489542#discussion_r2830273610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -1,19 +1,103 @@
> [...]
> +    imagemagick
> +    copyDesktopItems
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    _7zz
> +  ];
> +
> +  installPhase = lib.concatStringsSep "\n" [

```suggestion
  installPhase = ''
```
I would just stick to multiline strings here
