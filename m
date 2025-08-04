From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Mon, 04 Aug 2025 05:01:47 +0000
Message-ID: <430657.rc2250407574@nixpkgs.nixlore.dev>
In-Reply-To: <430657.rc2250213293@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev> <430657.rc2250213293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#discussion_r2250407574
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -21,14 +21,19 @@ stdenv.mkDerivation {
> [...]
> -
> -    patchShebangs --build \
> -      scripts/kernel-doc.py \
> -      scripts/split-man.pl
> -  '';
> +  postPatch =
> +    let
> +      scripts = lib.escapeShellArgs [

What are you suggesting instead? `lib.concatStringsSep " "`? As this code is structured, we need a nix string here, not a list, because we're going to interpolate it into a nix string.

Even thought `lib.concatStringsSep` would work here, I'd prefer `lib.escapeShellArgs`. Imagine if someone were to add a file in the future with a space in it.
