From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: modernize and adopt
Date: Wed, 28 Oct 2026 21:09:47 +0000
Message-ID: <577731.rc4406113523@nixpkgs.nixlore.dev>
In-Reply-To: <577731.rc4406052492@nixpkgs.nixlore.dev>
References: <577731@nixpkgs.nixlore.dev> <577731.rc4406052492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577731#discussion_r4406113523
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -21,22 +21,28 @@
>    memcached,
>    iana-etc,
>    nix-update-script,
> -}:
>  
> -stdenv.mkDerivation rec {
> +  doCheck ? true,

I wanted to remove the recursion and first had the doCheck in an let in block, but then found multiple other packages that had it as a top level attribute like in this PR currently.
So I went with that convention. Be it recursive or like this it can easily be overridden by a user.
