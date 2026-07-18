From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sview: 26_02 -> 26_07
Date: Sat, 18 Jul 2026 14:00:12 +0000
Message-ID: <542664.rc3608492023@nixpkgs.nixlore.dev>
In-Reply-To: <542664.rc3608483251@nixpkgs.nixlore.dev>
References: <542664@nixpkgs.nixlore.dev> <542664.rc3608483251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542664#discussion_r3608492023
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -24,13 +24,13 @@
> [...]
> +  version = "26.07";
>  
>    src = fetchFromGitHub {
>      owner = "gkv311";
>      repo = "sview";
> -    tag = version;
> -    hash = "sha256-UIA8bDGYVN8Zw23PkKprYrvcMubHzoquaSArLShu+aw=";
> +    tag = lib.replaceStrings ["."] ["_"] version;

```
replacing old 'sview-26.07'
installing 'sview-26.07'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

```
       … while evaluating derivation 'sview-26.07'
         whose name attribute is located at /home/mx2uller/devel/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'src' of derivation 'sview-26.07'
         at /home/mx2uller/devel/nixpkgs/pkgs/by-name/sv/sview/package.nix:29:3:
           28|
           29|   src = fetchFromGitHub {
             |   ^
           30|     owner = "gkv311";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found a string: "."
