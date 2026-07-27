From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Mon, 27 Jul 2026 22:31:54 +0000
Message-ID: <546052.rc3661372865@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc3661212901@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc3661212901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3661372865
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -46,13 +49,20 @@ let
> [...]
> +# We inline the function passed to `mapAttrs` below,
> +# instead of using a let expr, for performance reasons.
> +mapAttrs (
> +  _name: file:
> +  # nixpkgs-vet will error if the file doesn't exist. (NPV-143)
> +  # But due to to git's handling of empty directories, it's possible that empty
> +  # by-name directories exist locally. It's better to always do the
> +  # pathExists check: adding a config option for this is a 20% slowdown.

It seems far more preferable to avoid pathExists altogether. We could run it on the toplevel directories if we must.
