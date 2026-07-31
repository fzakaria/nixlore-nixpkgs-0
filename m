From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluent-gtk-theme: revert & remove GTK2
Date: Fri, 31 Jul 2026 16:17:07 +0000
Message-ID: <547751.rc3691805154@nixpkgs.nixlore.dev>
In-Reply-To: <547751.patch.f8d6e9226057@nixpkgs.nixlore.dev>
References: <547751@nixpkgs.nixlore.dev> <547751.patch.f8d6e9226057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547751#discussion_r3691805154
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    "solid"
> +    "float"
> +    "round"
> +    "blur"
> +    "noborder"
> +    "square"
> +  ]
> +  tweaks

This is a bit hard to follow. How about something like:


```suggestion
let
  pname = "fluent-gtk-theme";
  checkTheme = lib.checkListOfEnum
    "${pname}: theme variants"
    [
      "default"
      "purple"
      "pink"
      "red"
      "orange"
      "yellow"
      "green"
      "teal"
      "grey"
      "all"
    ]
    themeVariants;
  checkColors = lib.checkListOfEnum
    "${pname}: color variants"
    [
      "standard"
      "light"
      "dark"
    ]
    colorVariants;
  checkSizes = lib.checkListOfEnum
    "${pname}: size variants"
    [
      "standard"
      "compact"
    ]
    sizeVariants;
  checkTweaks = lib.checkListOfEnum
    "${pname}: tweaks"
    [
      "solid"
      "float"
      "round"
      "blur"
      "noborder"
      "square"
    ]
    tweaks;
  checkAll = checkTheme checkColors checkSizes checkTweaks;
in
checkAll
```
