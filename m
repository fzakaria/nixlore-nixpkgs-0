From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ngn-k: update package and allow usage on all architectures on linux and freebsd
Date: Tue, 10 Mar 2026 12:30:45 +0000
Message-ID: <498414.rc2911416201@nixpkgs.nixlore.dev>
In-Reply-To: <498414.rc2910618614@nixpkgs.nixlore.dev>
References: <498414@nixpkgs.nixlore.dev> <498414.rc2910618614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498414#discussion_r2911416201
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -58,9 +58,6 @@ stdenv.mkDerivation {
>      homepage = "https://codeberg.org/ngn/k";
>      license = lib.licenses.agpl3Only;
>      maintainers = [ lib.maintainers.sternenseemann ];
> -    platforms = [
> -      "x86_64-linux"
> -      "x86_64-freebsd"
> -    ];
> +    platforms = lib.platforms.all;

I mainly wanted to run this on `aarch64-linux` as that works with no issues

there's a patch provided in that issue that might work for darwin - I'll test it on both x86_64 and aarch64 darwin in a moment

if that patch makes it work, are you fine with leaving the platforms to all, or would you like it to be `linux ++ freebsd ++ darwin`?
