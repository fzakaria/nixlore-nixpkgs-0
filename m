From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: optionally expose botan-test and test vectors
Date: Sat, 15 Nov 2025 13:18:11 +0000
Message-ID: <460893.rc2529883456@nixpkgs.nixlore.dev>
In-Reply-To: <460893.rc2529881292@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev> <460893.rc2529881292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893#discussion_r2529883456
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
> @@ -156,10 +160,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  postInstall = ''
> -    cd "$out"/lib/pkgconfig
> -    ln -s botan-*.pc botan.pc || true
> -  '';
> +  postInstall =
> +    lib.optionals exposeSelftests ''

Yes, I also saw this, when testing again with `exposeSelftests = false;` because of the other comment above. Thanks for your feedback!
