From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoview: init at 2.4.0
Date: Thu, 12 Feb 2026 18:46:48 +0000
Message-ID: <488876.rc2800514222@nixpkgs.nixlore.dev>
In-Reply-To: <488876.patch.ca2b0ab94d94@nixpkgs.nixlore.dev>
References: <488876@nixpkgs.nixlore.dev> <488876.patch.ca2b0ab94d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488876#discussion_r2800514222
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoview/package.nix b/pkgs/by-name/ph/photoview/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  lapack,
> +  # Runtime dependencies
> +  exiftool,
> +  darktable,
> +  ffmpeg,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```

use the `finalAttrs: ...` pattern here instead of `rec`; it'll let users more easily apply overrides to the package
