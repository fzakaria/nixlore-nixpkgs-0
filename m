From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] uhd: 4.10.0.0 -> 4.11.0.0
Date: Fri, 25 Sep 2026 07:48:42 +0000
Message-ID: <566730.rc4102379071@nixpkgs.nixlore.dev>
In-Reply-To: <566730.patch.eabb98b070d4@nixpkgs.nixlore.dev>
References: <566730@nixpkgs.nixlore.dev> <566730.patch.eabb98b070d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566730#discussion_r4102379071
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -163,9 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> -    # Present both here and in buildInputs for cross compilation.
> -    python3
> -    python3.pkgs.mako
> +    (python3.withPackages (ps: [ ps.mako ]))

Why?
