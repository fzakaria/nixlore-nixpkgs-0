From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Tue, 31 Mar 2026 15:26:45 +0000
Message-ID: <502030.rc3016657705@nixpkgs.nixlore.dev>
In-Reply-To: <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3016657705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -32,10 +33,30 @@ buildGoModule {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/ory/oathkeeper/x.Version=${version}"
> +    "-X github.com/ory/oathkeeper/x.Version=v${version}"

I would recommend to switch from src.rev to src.tag and than do

```suggestion
    "-X github.com/ory/oathkeeper/x.Version=${src.tag}"
```
