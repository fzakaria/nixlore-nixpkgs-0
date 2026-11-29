From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easytier: make easytier-web optional and default withQuic to true
Date: Sun, 29 Nov 2026 14:34:01 +0000
Message-ID: <595038.rc4731796595@nixpkgs.nixlore.dev>
In-Reply-To: <595038.rc4731773511@nixpkgs.nixlore.dev>
References: <595038@nixpkgs.nixlore.dev> <595038.rc4731773511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595038#discussion_r4731796595
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -43,15 +48,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    buildNoDefaultFeatures = stdenv.hostPlatform.isMips;
>    buildFeatures = [
>      "system-certificates"
>    ]
>    ++ lib.optional stdenv.hostPlatform.isMips "mips"
> -  ++ lib.optional withQuic "quic";
> +  ++ lib.optional (stdenv.hostPlatform.isMips && withQuic) "quic";

I didn't examine the upstream part carefully at first, and instead just reused the existing condition `buildNoDefaultFeatures = stdenv.isMips`. Upon taking a closer look, however, I found that mips is actually already using the default features upstream.
