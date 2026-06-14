From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.26 -> 1.0.61
Date: Sun, 14 Jun 2026 06:46:04 +0000
Message-ID: <531383.rc3409137459@nixpkgs.nixlore.dev>
In-Reply-To: <531383.patch.3d0e3f3c7995@nixpkgs.nixlore.dev>
References: <531383@nixpkgs.nixlore.dev> <531383.patch.3d0e3f3c7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531383#discussion_r3409137459
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Upstream bundles linuxmusl prebuilds in the universal tarball; they are
> +    # not needed on glibc systems and make autoPatchelf fail on musl libc deps.
> +    find "$out"/lib/github-copilot-cli -depth -path '*/linuxmusl-*' -exec rm -rf '{}' +

Another option is to add `"libc.musl-*.so.1"` to `autoPatchelfIgnoreMissingDeps`. I am not sure which is best.
