From: "kornholi" <kornholi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: enable aarch64-darwin build
Date: Tue, 21 Jul 2026 08:28:21 +0000
Message-ID: <543229.rc3620570155@nixpkgs.nixlore.dev>
In-Reply-To: <543229.rc3609413656@nixpkgs.nixlore.dev>
References: <543229@nixpkgs.nixlore.dev> <543229.rc3609413656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543229#discussion_r3620570155
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
> @@ -173,7 +203,12 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://www.foundationdb.org";
>      license = lib.licenses.asl20;
> -    platforms = [ "x86_64-linux" ] ++ lib.optionals (!(avxEnabled version)) [ "aarch64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +    ]
> +    ++ lib.optionals (!(avxEnabled version)) [
> +      "aarch64-darwin"

`aarch64-linux` works fine on master, I use it myself. I don't see anything here that would break it.
