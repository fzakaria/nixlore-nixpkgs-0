From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 19:39:34 +0000
Message-ID: <454837.rc2456979071@nixpkgs.nixlore.dev>
In-Reply-To: <454837.rc2454856392@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.rc2454856392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2456979071
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -149,9 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postConfigure = ''
>      substituteInPlace src/auto/config.mk \
> -      --replace " -L${stdenv.cc.libc}/lib" "" \
> -      --replace " -L${darwin.libunwind}/lib" "" \
> -      --replace " -L${libiconv}/lib" ""
> +      --replace-warn " -L${stdenv.cc.libc}/lib" "" \
> +      --replace-warn " -L${darwin.libunwind}/lib" "" \
> +      --replace-warn " -L${libiconv}/lib" ""

I just tweaked them to be `--replace-warn` since I noticed there was a warning about using bare `--replace`, but I didn't feel like checking if the replacements were actually still finding anything to replace (since this is a rather old hack and stuff has changed since then). I can try deleting them outright and seeing what happens, though if I'm going to end up actually switching over to the nixpkgs toolchain for building this (in a future PR) then this will all get replaced anyway.
