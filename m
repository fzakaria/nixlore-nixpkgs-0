From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 13:30:10 +0000
Message-ID: <446331.rc2382441071@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382365943@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382365943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382441071
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -25,19 +25,26 @@
>    withCairo ? true,
>    cairo,
>  
> -  withPango ? stdenv.hostPlatform.isLinux,
> +  withPango ? withXorg,

pango requires xorg to be built. Not that pango doesn't work on wayland, it doesn't work without xorg.
