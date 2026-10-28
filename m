From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: default to darwin system certificate bundle
Date: Wed, 28 Oct 2026 20:54:45 +0000
Message-ID: <579756.rc4405981637@nixpkgs.nixlore.dev>
In-Reply-To: <579756.rc4400731045@nixpkgs.nixlore.dev>
References: <579756@nixpkgs.nixlore.dev> <579756.rc4400731045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579756#discussion_r4405981637
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -59,7 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
>        --set DISABLE_INSTALLATION_CHECKS 1 \
>        --set USE_BUILTIN_RIPGREP 0 \
>        --set-default CLAUDE_CODE_CERT_STORE system \
> -      ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        --set-default NODE_EXTRA_CA_CERTS /etc/ssl/certs/ca-certificates.crt \

switching to makeShellWrapper apparently still generates a binary, but with shell support? either way it works on my mac.
