From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add: nightdiamond cursor
Date: Wed, 24 Sep 2025 03:58:01 +0000
Message-ID: <445590.rc2374073650@nixpkgs.nixlore.dev>
In-Reply-To: <445590.r3260731708@nixpkgs.nixlore.dev>
References: <445590@nixpkgs.nixlore.dev> <445590.r3260731708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445590#discussion_r2374073650
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nightdiamond-cursors/default.nix b/pkgs/data/icons/nightdiamond-cursors/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/santoshxshrestha/NightDiamond-cursors";
> +    description = "NightDiamond cursor theme";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ santoshxshrestha ];

```suggestion
  meta = {
    homepage = "https://github.com/santoshxshrestha/NightDiamond-cursors";
    description = "NightDiamond cursor theme";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ santoshxshrestha ];
```
1. `with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon. Just prepend `lib.` where necessary, it's just 4 chars
2. Default meaning of GPL-3 is `GPL-3-only`, it only becomes `-or-later` if a) there are headers in source files and/or b) the metadata (metadata.xml, pyproject.toml, you name it) specifies `GPL3+` or `GPL-3.0-or-later` explicitly, and you have neither of these.
