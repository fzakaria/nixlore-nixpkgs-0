From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Mon, 04 Aug 2025 00:46:13 +0000
Message-ID: <430657.rc2250213293@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#discussion_r2250213293
X-GitHub-Login: SuperSandro2000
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

We don't need to escape anything here.
