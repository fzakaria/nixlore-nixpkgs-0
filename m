From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Tue, 11 Nov 2025 22:13:05 +0000
Message-ID: <459211.rc2515977159@nixpkgs.nixlore.dev>
In-Reply-To: <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2515977159
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -6,38 +6,45 @@
> [...]
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "containerd";
>      repo = "nerdctl";
> -    rev = "v${version}";
> -    hash = "sha256-GHFs8QvLcXu+DZ851TCLI7EVc9wMS5fRC4TYBXzyv3Q=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
using this avoids issues where there's a tag and branch with the same name

(please double check the hash doesn't change)
