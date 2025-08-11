From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 25.6.1 -> 25.8
Date: Mon, 11 Aug 2025 21:12:44 +0000
Message-ID: <432804.rc2268028041@nixpkgs.nixlore.dev>
In-Reply-To: <432804.patch.b3524407effb@nixpkgs.nixlore.dev>
References: <432804@nixpkgs.nixlore.dev> <432804.patch.b3524407effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432804#discussion_r2268028041
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -88,6 +90,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  patches = [
> +    # Needed to allow WiVRn in-stream GUI to launch Steam games
> +    (fetchpatch {
> +      url = "https://github.com/WiVRn/WiVRn/commit/30ceab5b3082cbc545acf8bc8ca4a24279e6f738.diff";
> +      hash = "sha256-BD6MhCET7hdjog8rkl7G2l7/zGfVATpNAhNie0efOlA=";
> +    })

I think you should add a `name` so it's easier to tell which package this belongs to. I.e. `wivrn-allow-launching-steam-games.patch`
