From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0-unstable-2024-12-17 -> 0.2.0
Date: Mon, 11 Aug 2025 14:54:23 +0000
Message-ID: <431420.rc2267039180@nixpkgs.nixlore.dev>
In-Reply-To: <431420.rc2267027484@nixpkgs.nixlore.dev>
References: <431420@nixpkgs.nixlore.dev> <431420.rc2267027484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431420#discussion_r2267039180
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
> @@ -5,19 +5,20 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Thumuss";
>      repo = "utpm";
> -    rev = "6c2cabc8e7e696ea129f55aa7732a6be63bc2319";
> -    hash = "sha256-uuET0BG2kBFEEWSSZ35h6+tnqTTjEHOP50GR3IkL+CE=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-aXIHeYPY11vE6ALHfccv8DLnTTCXVjlmaeeA5YRzdzc=";
> +    postFetch = ''sed -i 's/version = "0.2.0"/version = "${finalAttrs.version}"/' $out/Cargo.toml'';

I was afraid that it'll conflict (because manifest specifies 0.2.1 and lockfile specifies 0.2.0), but no, build succeeds and `utpm --version` prints `0.2.1`
