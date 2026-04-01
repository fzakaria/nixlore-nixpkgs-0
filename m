From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Wed, 01 Apr 2026 10:23:02 +0000
Message-ID: <505658.rc3021174166@nixpkgs.nixlore.dev>
In-Reply-To: <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3021174166
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -20,27 +20,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>      # Manpage
> -    mkdir -p ${placeholder "man"}/share/man/man{1..9}
>      installManPage doc/zinit.1
>  
> +    mkdir -p $doc/share/doc/zinit
> +    install -m0644 doc/zsdoc/*.adoc $doc/share/doc/zinit
> +    install -m0644 doc/HACKING.md $doc/share/doc/zinit

upstream doc: https://github.com/zdharma-continuum/zinit/blob/main/doc/HACKING.md

Results from `zinit.doc`; as per old TODO that stated `output doc through zshelldoc`
