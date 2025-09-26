From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 12:26:28 +0000
Message-ID: <446331.rc2382258703@nixpkgs.nixlore.dev>
In-Reply-To: <446331.patch.29b522ae1ef9@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.patch.29b522ae1ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382258703
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -25,29 +25,27 @@
> [...]
> -  withPango ? false,
> -  pango,
> -
>    withDocs ? true,
>    doxygen,
>    graphviz,
>  
> +  withXorg ? stdenv.hostPlatform.isLinux,

Are there instances where you're on Linux and you'd like to turn Xorg support off or is this for readability purposes?

I see that you've added wayland support for fltk14, but not fltk13. Does the latter not support it? If that's the case, it doesn't make sense to add the option to disable Xorg if it's the only option.
