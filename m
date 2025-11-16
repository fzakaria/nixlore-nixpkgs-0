From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.text-icu: disable homebrew flag
Date: Sun, 16 Nov 2025 19:30:21 +0000
Message-ID: <462106.rc2532179664@nixpkgs.nixlore.dev>
In-Reply-To: <462106.rc2532154960@nixpkgs.nixlore.dev>
References: <462106@nixpkgs.nixlore.dev> <462106.rc2532154960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462106#discussion_r2532179664
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -391,6 +391,10 @@ self: super:
>        '';
>      }) super.rio;
>  
> +    # Don't use homebrew icu on macOS
> +    # https://github.com/NixOS/nixpkgs/issues/462046
> +    text-icu = appendConfigureFlags [ "-f-homebrew" ] super.text-icu;

👍
