From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 28 Jul 2026 00:32:39 +0000
Message-ID: <546052.rc3661892324@nixpkgs.nixlore.dev>
In-Reply-To: <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3661892324
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -22,37 +23,41 @@ let
> [...]
> +let
> +  # Avoid allocating `{ }` for every package.
> +  flippedCallPackage = flip self.callPackage { };
> +  # nixpkgs-vet will error if the file doesn't exist. (NPV-143)
> +  # But due to to git's handling of empty directories, it's possible that empty
> +  # by-name directories exist locally. It's better to always do the
> +  # pathExists check: adding a config option for this is a 20% slowdown.
> +  callPackageForFile = _name: file: if pathExists file then flippedCallPackage file else null;

We can get rid of the pathExists check now, since any empty directories will now be ignored.
