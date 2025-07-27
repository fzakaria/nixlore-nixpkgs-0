From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] koka: 3.1.2 -> 3.2.2
Date: Sun, 27 Jul 2025 09:53:14 +0000
Message-ID: <428791.rc2233890920@nixpkgs.nixlore.dev>
In-Reply-To: <428791.patch.0b5647dabd4a@nixpkgs.nixlore.dev>
References: <428791@nixpkgs.nixlore.dev> <428791.patch.0b5647dabd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428791#discussion_r2233890920
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koka/package.nix b/pkgs/by-name/ko/koka/package.nix
> @@ -62,13 +42,20 @@ let
> [...]
>    isExecutable = true;
> -  libraryToolDepends = [ hpack ];
> -  executableHaskellDepends = [
> +
> +  buildTools = [ makeWrapper ];
> +
> +  libraryToolDepends = with haskellPackages; [
> +    hpack

If you're being particular, this should also go into `buildTools`.
