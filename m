From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusee-nano: fix version scheme
Date: Mon, 20 Jul 2026 18:33:13 +0000
Message-ID: <543810.rc3616651164@nixpkgs.nixlore.dev>
In-Reply-To: <543810.rc3614412344@nixpkgs.nixlore.dev>
References: <543810@nixpkgs.nixlore.dev> <543810.rc3614412344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543810#discussion_r3616651164
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusee-nano/package.nix b/pkgs/by-name/fu/fusee-nano/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "fusee-nano";
> -  version = "unstable-2023-05-17";
> +  version = "0.5.3-unstable-2023-05-17";

I wrote this cursed piece of code, in case you want to test it for other repos:
```
(
git clone https://github.com/DavidBuchanan314/fusee-nano
cd fusee-nano
date -u -d"@$(git rev-list -1 --no-commit-header --format=%ct 2979d34f470d02f34594d8d59be1f5c7bf4bf73f)" "+%F" >&6
cd ..
rm -rf fusee-nano
) 6>&1 1>/dev/null 2>/dev/null
```

The important function is mostly `git rev-list -1 --no-commit-header --format=%ct $commit_reference`, and then using `date -u -d@$timestamp +%F`.
