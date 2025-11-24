From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtc: Clean-up and fix cross-builds
Date: Mon, 24 Nov 2025 05:25:00 +0000
Message-ID: <450055.rc2554674084@nixpkgs.nixlore.dev>
In-Reply-To: <450055.rc2466983002@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev> <450055.rc2466983002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055#discussion_r2554674084
X-GitHub-Login: ShamrockLee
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

Ah! I see. You want `setuptools-scm` be overridable for `python3Packages.dtc`.

Still, this does not make much difference under the current `python3Packages` structure. As many Python packages expect all the indirect runtime dependencies to appear in the run-time environment as a direct runtime dependency, one must override the whole `python3Packages` to ensure that only one version of each package is used in the whole dependency tree. (This kinda defeats the purpose of Nix, but it's hard to change in the short term.)
