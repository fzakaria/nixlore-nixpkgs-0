From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: disable failing Darwin test
Date: Tue, 01 Dec 2026 20:57:06 +0000
Message-ID: <575809.rc4760880525@nixpkgs.nixlore.dev>
In-Reply-To: <575809.patch.951d897e4746@nixpkgs.nixlore.dev>
References: <575809@nixpkgs.nixlore.dev> <575809.patch.951d897e4746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575809#discussion_r4760880525
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
> @@ -85,6 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
>      testArgs+=(-xrepo::init::extended_1)
>      testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
>  
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # macOS 27 returns EINVAL where earlier versions returned ENOTEMPTY.
> +      testArgs+=(-xcheckout::icase::overwrites_links_for_folders_when_forced)
> +    ''}
> +

Silly question. Could a Linux rebuild be avoided if this empty line was removed?
