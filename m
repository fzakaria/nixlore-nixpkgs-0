From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Tue, 20 Oct 2026 01:22:57 +0000
Message-ID: <574002.rc4320541156@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4319572610@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4319572610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4320541156
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
> @@ -30,55 +48,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    swift-corelibs-foundation
> +    swift-corelibs-libdispatch
> +    swift-foundation
> +    swift-foundation-icu
> +  ];
> 
>    # Tests crash with `*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated`
>    doCheck = false; # !stdenv.hostPlatform.isDarwin;

Sounds like a job for `versionCheckHook`. I’ve added it. Once Handy finishes building, I’ll rebuild to see how/where it breaks.
