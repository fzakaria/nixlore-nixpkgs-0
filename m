From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 14:52:07 +0000
Message-ID: <495221.rc2867538693@nixpkgs.nixlore.dev>
In-Reply-To: <495221.r3870485801@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev> <495221.r3870485801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221#discussion_r2867538693
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix b/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cp -r "Colorful Color Schemes"/* "$out/share/color-schemes/"
> +    cp -r "Colorful Icons Themes/Colorful-Dark-Icons" "$out/share/icons/"
> +  '';
> +
> +  meta = {
> +    description = "Port of the Colorful-Dark-Global-6 theme for Plasma";
> +    homepage = "https://github.com/L4ki/Colorful-Plasma-Themes/";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
the plain `gpl3` license is deprecated (it's not obvious, you'd have to look in lib/licenses.nix to see)
I don't see "gpl3 or later" in the text of the repo's license (only in the gpl's explanation of itself), so let's do this to be safe
