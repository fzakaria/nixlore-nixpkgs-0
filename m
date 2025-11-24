From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtc: Clean-up and fix cross-builds
Date: Mon, 24 Nov 2025 17:16:57 +0000
Message-ID: <450055.rc2557116428@nixpkgs.nixlore.dev>
In-Reply-To: <450055.rc2466983002@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev> <450055.rc2466983002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055#discussion_r2557116428
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -39,43 +43,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pkg-config
> -    which
>    ]
>    ++ lib.optionals pythonSupport [
> -    python
> -    python.pkgs.setuptools-scm
> +    python3
> +    setuptools-scm

Being overridable is mostly not something that I think matters. The flow is something like this:

1. `pkgs.dtc`
   * This will have `pythonSupport` evaluate to `false`
   * This means that `setuptools-scm` is is not needed, so it being `null` is perfectly fine
2. `python3Packages.dtc`
   * This sets `pythonSupport` to true
   * `setuptools-scm` is now required
   * `python3Packages.callPackage` provides `setuptools-scm` to the package function

Overriding is not a particularly important thing, I'm unsure why yall are so fixated upon it.
