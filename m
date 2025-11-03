From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: 2.10.5 -> 2.12.0
Date: Mon, 03 Nov 2025 16:11:50 +0000
Message-ID: <457801.rc2487051498@nixpkgs.nixlore.dev>
In-Reply-To: <457801.rc2486988948@nixpkgs.nixlore.dev>
References: <457801@nixpkgs.nixlore.dev> <457801.rc2486988948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457801#discussion_r2487051498
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -50,8 +48,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "willuhn";
>      repo = "jameica";
> -    rev = "V_${builtins.replaceStrings [ "." ] [ "_" ] _version}_BUILD_${_build}";
> -    hash = "sha256-xzSyq5Cse/TCzyb/eQNZyQS/I3mcPsvzWk3VjZg95gE=";
> +    rev = "b74b160643b18171d2d185b80b60e82a02a75898";

Interesting choice. Branches might be something for a 2.12.x maintenance branch, but I'd much prefer tags. Version numbers are immutable.

Let's add a comment to the code, this conversation here will be much harder to find for someone else looking to update the expression.

```
# Releases currently happen on branches named like the version number. Rev of the "2.12.0" branch.
```
