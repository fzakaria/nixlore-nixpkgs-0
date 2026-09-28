From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] treewide: fix licenses
Date: Mon, 28 Sep 2026 09:54:43 +0000
Message-ID: <567277.rc4120802824@nixpkgs.nixlore.dev>
In-Reply-To: <567277.patch.e288d48f03ff@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev> <567277.patch.e288d48f03ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277#discussion_r4120802824
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinty/package.nix b/pkgs/by-name/ti/tinty/package.nix
> @@ -33,7 +33,7 @@ rustPlatform.buildRustPackage {
>      description = "Base16 and base24 color scheme manager";
>      homepage = "https://github.com/tinted-theming/tinty";
>      changelog = "https://github.com/tinted-theming/tinty/blob/refs/tags/v${version}/CHANGELOG.md";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license =
      with lib.licenses;
      AND [
        gpl3Only
        mpl20
        bsd2
        bsd3
      ];
```
https://github.com/tinted-theming/tinty/tree/v0.34.1#license
