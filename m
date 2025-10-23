From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 19:31:52 +0000
Message-ID: <454837.rc2456942512@nixpkgs.nixlore.dev>
In-Reply-To: <454837.rc2456096935@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.rc2456096935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2456942512
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -191,12 +212,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Remove manpages from tools we aren't providing
> -    find $out/Applications/MacVim.app/Contents/man -name evim.1 -delete
> +    find $out/Applications/MacVim.app/Contents/man \( -name evim.1 -or -name eview.1 \) -delete
> +    rm $out/Applications/MacVim.app/Contents/man/man1/mvim.1
> +  ''
> +  + optionalString stdenv.isAarch64 ''
> +    # Resign the binary and set the linker-signed flag.
> +    rcodesign sign --code-signature-flags linker-signed $exe

The answer is that I didn't know about that hook. That said, we only need to resign one binary, and it looks like that hook is going to check every single file to see if it needs a signature, so that's going to end up doing a lot more work for the same effect.
