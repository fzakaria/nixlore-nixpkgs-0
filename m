From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 19:59:44 +0000
Message-ID: <560966.rc3952343452@nixpkgs.nixlore.dev>
In-Reply-To: <560966.patch.341dd100a455@nixpkgs.nixlore.dev>
References: <560966@nixpkgs.nixlore.dev> <560966.patch.341dd100a455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560966#discussion_r3952343452
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    runHook preInstallCheck
> +
> +    PATH="$out/bin:$PATH"
> +    mkdir -p "$TMPDIR/tgrep-install-check"
> +    pushd "$TMPDIR/tgrep-install-check"
> +    echo "the quick brown fox jumps over the lazy dog" > ./file.txt
> +    tgrep index .
> +    tgrep --color never "brown f.x" . | grep "the quick brown fox jumps over the lazy dog"

This needs to be gated on `stdenv.buildPlatform.canExecute stdenv.hostPlatform` not to break cross compile.
