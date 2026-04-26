From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 20:55:44 +0000
Message-ID: <513735.rc3144153178@nixpkgs.nixlore.dev>
In-Reply-To: <513735.rc3143964213@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.rc3143964213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3144153178
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -55,6 +55,12 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>    postPatch = ''
>      touch xformers/components/__init__.py
>      touch xformers/components/attention/__init__.py
> +
> +    # https://github.com/facebookresearch/xformers/issues/1394

What do you mean?
Usually what we do is:
- Submit a PR upstream
- Reference the commit (yes, on your fork, but through the commit hash) using `fetchpatch`

Everything is known at review time, and there's no way for you to change it without going through another nixpkgs PR.
Nothing is unsafe about that (as long as you don't use the mutable PR link).
