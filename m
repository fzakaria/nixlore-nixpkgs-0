From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Tue, 11 Nov 2025 00:00:41 +0000
Message-ID: <453248.rc2512368225@nixpkgs.nixlore.dev>
In-Reply-To: <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev> <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#discussion_r2512368225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
> @@ -34,30 +35,35 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/regclient/regclient/internal/version.vcsTag=${tag}"
> +    "-X github.com/regclient/regclient/internal/version.vcsTag=${finalAttrs.tag}"

```suggestion
    "-X github.com/regclient/regclient/internal/version.vcsTag=${finalAttrs.src.rev}"
```
