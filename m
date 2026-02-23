From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: fix for Linux 6.19
Date: Mon, 23 Feb 2026 07:11:18 +0000
Message-ID: <490939.rc2839369122@nixpkgs.nixlore.dev>
In-Reply-To: <490939.patch.5e4242bed338@nixpkgs.nixlore.dev>
References: <490939@nixpkgs.nixlore.dev> <490939.patch.5e4242bed338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490939#discussion_r2839369122
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -11,39 +10,33 @@ stdenv.mkDerivation {
> [...]
> -    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
> -    # patchShebangs skips symlinks
> -
>      patchShebangs --build \
> -      scripts/kernel-doc.py \
> -      scripts/split-man.pl
> +      tools/docs \
> +      scripts/kernel-doc.py

`scripts/kernel-doc.py` should be removed, since it no longer exists. https://github.com/torvalds/linux/commit/eba6ffd126cd52358181ed5a179644a161f9c65f#diff-2edf09d393b246dab6c82a3023e934b5d390c659c2611d18ac519e36063ee541
