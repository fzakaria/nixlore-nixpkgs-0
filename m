From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: add warning to check timestamp
Date: Thu, 11 Sep 2025 19:51:57 +0000
Message-ID: <442057.rc2342184726@nixpkgs.nixlore.dev>
In-Reply-To: <442057.patch.e8f40168fbd0@nixpkgs.nixlore.dev>
References: <442057@nixpkgs.nixlore.dev> <442057.patch.e8f40168fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442057#discussion_r2342184726
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -14,10 +14,12 @@ stdenv.mkDerivation {
>    version = "1.2.70.409";
>  
>    src =
> +    # WARNING: This Wayback Machine URL redirects to the closest timestamp.
> +    # Future maintainers must manually check the timestamp exists.
>      if stdenv.hostPlatform.isAarch64 then
>        (fetchurl {
>          url = "https://web.archive.org/web/20250826093914/https://download.scdn.co/SpotifyARM64.dmg";

```suggestion
        url = "https://web.archive.org/web/20250829211423/https://download.scdn.co/SpotifyARM64.dmg";
```
Since we are going at it, might as well change the URL to the exact timestamp for that version.
