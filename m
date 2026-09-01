From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: Use installFonts hook
Date: Tue, 01 Sep 2026 18:31:16 +0000
Message-ID: <558855.rc3907141803@nixpkgs.nixlore.dev>
In-Reply-To: <558855.patch.3bd263d45c39@nixpkgs.nixlore.dev>
References: <558855@nixpkgs.nixlore.dev> <558855.patch.3bd263d45c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558855#discussion_r3907141803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
> @@ -29,21 +30,20 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    "webfont"
> +  ];
>  
>    meta = {
>      description = "Typeface made for developers";
>      homepage = "https://jetbrains.com/mono/";
> -    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${version}/Changelog.md";
> +    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${finalAttrs.version}/Changelog.md";

```suggestion
    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/${finalAttrs.src.tag}/Changelog.md";
```
