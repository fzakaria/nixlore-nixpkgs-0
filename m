From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Fri, 17 Apr 2026 11:42:27 +0000
Message-ID: <510662.rc3099975519@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3099975519
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,93 +1,43 @@
> [...]
> -  version = "0.15.3";
> -  pyproject = true;
> +  version = "0.2604.0";
>  
>    src = fetchFromGitHub {
>      owner = "mautrix";
>      repo = "telegram";
>      tag = "v${finalAttrs.version}";

Hey, it would be great to have consistency between the mautrix packages, meaning that all of them use the same version scheme.
I'm open for alternatives, but they should effect every mautrix package.
```suggestion
buildGoModule rec {
  pname = "mautrix-telegram";
  version = "26.04";
  tag = "v0.2604.0";

  src = fetchFromGitHub {
    owner = "mautrix";
    repo = "telegram";
    inherit tag;
```
