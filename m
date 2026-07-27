From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Mon, 27 Jul 2026 22:22:48 +0000
Message-ID: <546052.rc3661324395@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc3661217365@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc3661217365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3661324395
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -46,13 +49,20 @@ let
> [...]
> +  # nixpkgs-vet will error if the file doesn't exist. (NPV-143)
> +  # But due to to git's handling of empty directories, it's possible that empty
> +  # by-name directories exist locally. It's better to always do the
> +  # pathExists check: adding a config option for this is a 20% slowdown.
> +  if pathExists file then
> +    (
> +      # Avoid allocating `{ }` for every package.
> +      flip self.callPackage { }

I had thought I had tested this, but let me try again.

Before: commit 3aa32cee4109ca9f378978e4ad2e937a693ab8dd, stats at https://github.com/NixOS/nixpkgs/actions/runs/30308386138/attempts/1#summary-90118867877
