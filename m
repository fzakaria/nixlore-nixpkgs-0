From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Mon, 04 Aug 2025 05:02:48 +0000
Message-ID: <430657.rc2250408585@nixpkgs.nixlore.dev>
In-Reply-To: <430657.r3082692863@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev> <430657.r3082692863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#discussion_r2250408585
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -21,14 +21,19 @@ stdenv.mkDerivation {
> [...]
> -    patchShebangs --build \
> -      scripts/kernel-doc.py \
> -      scripts/split-man.pl
> -  '';
> +  postPatch =
> +    let
> +      scripts = lib.escapeShellArgs [
> +        # Use scripts/kernel.py rather than scripts/kernel.doc because

I don't understand this comment. I don't see `scripts/kernel.py` nor `scripts/kernel.doc` mentioned anywhere in this diff.
