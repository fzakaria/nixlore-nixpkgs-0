From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Tue, 11 Nov 2025 00:00:10 +0000
Message-ID: <453248.rc2512367478@nixpkgs.nixlore.dev>
In-Reply-To: <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev> <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#discussion_r2512367478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
> @@ -16,15 +17,15 @@ let
> [...]
>  in
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {
>    pname = "regclient";
>    version = "0.9.2";
> -  tag = "v${version}";
> +  tag = "v${finalAttrs.version}";

```suggestion
```
it is not really a standard thing to declare tag here
