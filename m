From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 22:08:12 +0000
Message-ID: <454837.rc2457572964@nixpkgs.nixlore.dev>
In-Reply-To: <454837.rc2456096935@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.rc2456096935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2457572964
X-GitHub-Login: emilazy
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

Fair enough. I’m surprised if `install_name_tool` is breaking the signature, as ours doesn’t, but maybe this is something weird with the Xcode toolchain being used here.
