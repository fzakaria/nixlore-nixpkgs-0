From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Mon, 04 Aug 2025 10:43:38 +0000
Message-ID: <430657.rc2251105619@nixpkgs.nixlore.dev>
In-Reply-To: <430657.rc2250213293@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev> <430657.rc2250213293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#discussion_r2251105619
X-GitHub-Login: illdefined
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

`toString` could be used as it is `lib.concatStringsSep " "`. I believe however that this is bad practice, even if it is very common in nixpkgs.

The _current_ list definition does not contain any strings with characters requiring escaping, it is however used as an argument for a shell command and as such should always be escaped defensively in my opinion.
