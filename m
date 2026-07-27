From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Mon, 27 Jul 2026 22:22:34 +0000
Message-ID: <546052.rc3661322869@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc3661212901@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc3661212901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3661322869
X-GitHub-Login: mdaniels5757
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

Yes, but adding a config option means that `stage.nix` needs to accept the config option and provide it to `by-name-overlay.nix`. That means that https://github.com/NixOS/nixpkgs/blob/00d9b73f8b00d84ef23e6cb3bde098dc449f9cf0/pkgs/top-level/stage.nix#L13-L18 cannot take advantage of the import-value cache (because it won't be at the top of the file).

It seems that losing that causes much worse performance than checking for path existence on every file.
