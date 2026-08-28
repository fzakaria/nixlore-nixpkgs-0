From: "ITGourmand" <ITGourmand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imageglass: init at 10.0.5.825
Date: Fri, 28 Aug 2026 11:22:23 +0000
Message-ID: <556549.rc3880175344@nixpkgs.nixlore.dev>
In-Reply-To: <556549.rc3876854901@nixpkgs.nixlore.dev>
References: <556549@nixpkgs.nixlore.dev> <556549.rc3876854901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556549#discussion_r3880175344
X-GitHub-Login: ITGourmand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  pname = "imageglass";
> +  version = "10.0.5.825";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/d2phap/ImageGlass/releases/download/${finalAttrs.version}/ImageGlass_${finalAttrs.version}_linux-x64.tar.gz";

So I found the root cause! The runtime crash popups were happening because theme assets were failing to install due to a read-only permission issue in `$src`.

When using `cp -r` from `$src` to `$out/lib/...`, file permissions were preserved as read-only. This broke the subsequent asset setup during `postInstall` and led to missing theme files at runtime (`Kobe-Light`).

Using `cp -r --no-preserve=mode` in `postInstall` resolved the issue completely. I have updated the PR to build directly from source using `buildDotnetModule` like you wanted.

So yep that was a dump misktake from me sorry again for the inconvenience. 🙇🙇
