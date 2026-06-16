From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Tue, 16 Jun 2026 16:08:24 +0000
Message-ID: <531970.rc3422274565@nixpkgs.nixlore.dev>
In-Reply-To: <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3422274565
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -121,6 +122,18 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>        ]
>      }
>  
> +    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) /* sh */ ''
> +      mkdir -p "$TMPDIR"
> +      cmdliner tool-completion --standalone-completion bash nixtamal >"$TMPDIR/completion.bash"
> +      tmp="$(mktemp nixtamal-zsh-completions.XXXXXXXXXX)"

This line seems to be unused now?
