From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: fix darwin build
Date: Sat, 11 Jul 2026 14:55:26 +0000
Message-ID: <540744.rc3564418046@nixpkgs.nixlore.dev>
In-Reply-To: <540744.patch.64387acfe4e6@nixpkgs.nixlore.dev>
References: <540744@nixpkgs.nixlore.dev> <540744.patch.64387acfe4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540744#discussion_r3564418046
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -60,6 +65,7 @@ buildGoModule (finalAttrs: {
>      description = "Terminal Winamp - a retro terminal music player inspired by Winamp 2.x";
>      homepage = "https://github.com/bjarneo/cliamp";
>      license = lib.licenses.mit;
> +    platform = with lib.platforms; darwin + linux;

```suggestion
    platforms = with lib.platforms; darwin ++ linux;
```
Otherwise it does not eval
