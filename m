From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcl8690cdw: 1.3.0-0 -> 1.5.0-3
Date: Mon, 16 Mar 2026 00:31:44 +0000
Message-ID: <498450.rc2937635033@nixpkgs.nixlore.dev>
In-Reply-To: <498450.rc2937541791@nixpkgs.nixlore.dev>
References: <498450@nixpkgs.nixlore.dev> <498450.rc2937541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498450#discussion_r2937635033
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
> @@ -53,14 +61,14 @@ stdenv.mkDerivation rec {
> [...]
>        }
>  
> -    # need to use i686 glibc here, these are 32bit proprietary binaries
> -    interpreter=${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2
> -    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl8690cdwfilter
> +    # Adding x86_64 binaries
> +    ${myPatchElf "$dir/lpd/x86_64/brmfcl8690cdwfilter"}
> +    ${myPatchElf "$dir/lpd/x86_64/brprintconf_mfcl8690cdw"}

Applied all suggestions — switched to HTTPS, hardcoded package names in URLs, replaced myPatchElf with a for loop, and converted to SRI hash format. Force pushed as a single amended commit.
