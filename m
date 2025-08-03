From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inlyne: install .desktop file
Date: Sun, 03 Aug 2025 18:33:41 +0000
Message-ID: <429131.rc2250087535@nixpkgs.nixlore.dev>
In-Reply-To: <429131.rc2250000759@nixpkgs.nixlore.dev>
References: <429131@nixpkgs.nixlore.dev> <429131.rc2250000759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429131#discussion_r2250087535
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
> @@ -55,6 +55,9 @@ rustPlatform.buildRustPackage rec {
>        --bash completions/inlyne.bash \
>        --fish completions/inlyne.fish \
>        --zsh completions/_inlyne
> +
> +    mkdir -p $out/share/applications
> +    cp assets/inlyne.desktop $out/share/applications
>    '';

Concatenate because `install` will work even when `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is `false`?
