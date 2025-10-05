From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Sun, 05 Oct 2025 20:00:27 +0000
Message-ID: <446288.rc2404642125@nixpkgs.nixlore.dev>
In-Reply-To: <446288.rc2384810466@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.rc2384810466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2404642125
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -31,64 +30,110 @@ stdenv.mkDerivation rec {
> [...]
> +  # Upstream lacks install rules; install manually from the build dir.
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/bin" "$out/lib"
> +    # binary
> +    install -m755 love "$out/bin/love"
> +    # shared lib: keep the exact filename the binary links against
> +    if [ -f libliblove.dylib ]; then

So that it doesn't error out if it the dylib doesn't exist. I've make a slightly more elegant approach. But I've also been too slow with this PR and now the git history is all over the place. Gonna make a new PR in a minute.
