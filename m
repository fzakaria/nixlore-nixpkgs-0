From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 15:18:49 +0000
Message-ID: <446331.rc2382730126@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382349851@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382349851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382730126
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -25,19 +25,26 @@
> [...]
>  
>    withDocs ? true,
>    doxygen,
>    graphviz,
>  
> +  withXorg ? stdenv.hostPlatform.isLinux,
> +
> +  withWayland ? stdenv.hostPlatform.isLinux && withCairo,

Made pango default-disabled if cairo is disabled, and added a comment.
