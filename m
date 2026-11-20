From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-calendar-app: init at 1.144.0
Date: Fri, 20 Nov 2026 09:47:55 +0000
Message-ID: <587863.rc4640935623@nixpkgs.nixlore.dev>
In-Reply-To: <587863.patch.0fb2e10b321b@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev> <587863.patch.0fb2e10b321b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863#discussion_r4640935623
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "notion-calendar-app";
> +  version = "1.143.0";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://calendar-desktop-release.notion-static.com/Notion%20Calendar-1.143.0-arm64.dmg";

Use `finalAttrs.version` here so version bumps only need one change:
```suggestion
    url = "https://calendar-desktop-release.notion-static.com/Notion%20Calendar-${finalAttrs.version}-arm64.dmg";
```
