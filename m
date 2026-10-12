From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fceux: 2.6.6-unstable-2026-05-30 -> 2.7.0
Date: Mon, 12 Oct 2026 20:53:23 +0000
Message-ID: <572743.rc4252229202@nixpkgs.nixlore.dev>
In-Reply-To: <572743.rc4247438154@nixpkgs.nixlore.dev>
References: <572743@nixpkgs.nixlore.dev> <572743.rc4247438154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572743#discussion_r4252229202
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
> @@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
> [...]
> +  version = "2.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "TASEmulators";
>      repo = "fceux";
> -    rev = "a62b868e9247c4aafd66f597cdfa8d2609704087";
> -    hash = "sha256-nwlBRlIMUoLJO4T6Grle2AJYTpHt+as/cBMBegsL748=";
> +    rev = "fceux-${finalAttrs.version}";

There's a niche reason on why it's better to use `tag` for a `tag`
But yeah, unfortunately this behavior is still very prevalent in nixpkgs :(

https://nixos.org/manual/nixpkgs/stable/#fetchgit
> If you want to fetch a tag you should pass the `tag` parameter instead of `rev` which has the same effect as setting `rev = "refs/tags"/${version}"`. This is safer than just setting `rev = version` w.r.t. possible branch and tag name conflicts.
