From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtach: cleanup
Date: Thu, 15 Oct 2026 05:28:09 +0000
Message-ID: <477356.rc4279381207@nixpkgs.nixlore.dev>
In-Reply-To: <477356.patch.8ef9b256c19b@nixpkgs.nixlore.dev>
References: <477356@nixpkgs.nixlore.dev> <477356.patch.8ef9b256c19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477356#discussion_r4279381207
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
> @@ -18,15 +20,23 @@ stdenv.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -D dtach $out/bin/dtach
> +    install -D dtach $out/bin/${finalAttrs.meta.mainProgram}

I've been discouraged from doing stuff like this in the past, not sure if that's still the case.
