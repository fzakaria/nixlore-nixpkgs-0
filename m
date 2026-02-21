From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Don't rely on file extension to identify dynamic libraries
Date: Sat, 21 Feb 2026 20:40:54 +0000
Message-ID: <488112.rc2836597039@nixpkgs.nixlore.dev>
In-Reply-To: <488112.patch.24c57a581ca1@nixpkgs.nixlore.dev>
References: <488112@nixpkgs.nixlore.dev> <488112.patch.24c57a581ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488112#discussion_r2836597039
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -422,13 +422,20 @@ let
> [...]
>              rm "$file"
>              cp "${browser}/${appPath}/$file" "$file"
>            done
>  
> +          # Mach-O shared libraries must be copied, not symlinked, otherwise some
> +          # functionality like Crypto API and audio/video codecs is broken.
> +          while IFS= read -r -d "" file; do
> +            if file -bL "$file" | grep -q "Mach-O.*dynamically linked shared library"; then

I am a bit cautious of tying this logic to the exact format of the output for `file`. How about: `otool -l $file | grep -q ID_DYLIB`? Or `llvm-objdump -p $file | grep -q LC_ID_DYLIB` if we'd like to avoid dependency on an Apple tool.
