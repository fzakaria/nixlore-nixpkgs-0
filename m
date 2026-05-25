From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfhack: move env variables into env for structuredAttrs
Date: Mon, 25 May 2026 19:46:10 +0000
Message-ID: <524001.rc3299729967@nixpkgs.nixlore.dev>
In-Reply-To: <524001.patch.b58a49e4e426@nixpkgs.nixlore.dev>
References: <524001@nixpkgs.nixlore.dev> <524001.patch.b58a49e4e426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524001#discussion_r3299729967
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -145,8 +145,19 @@ stdenv.mkDerivation {
> [...]
>  
> -  # gcc 11 fix
> -  CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
> +  env = {
> +    # gcc 11 fix
> +    CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
> +
> +    NIX_CFLAGS_COMPILE = toString (

`toString` on a list is _fine_, but sometimes confusing for new contributors.

Arguably, `concatStringsSep " "` is more readable, but does the same thing.

(not blocking)
