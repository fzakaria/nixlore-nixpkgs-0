From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 12 Sep 2025 23:06:10 +0000
Message-ID: <427944.rc2345576404@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2345576404
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-smi/default.nix b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
> @@ -33,11 +42,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mv $out/libexec/rocm_smi/.rsmiBindingsInit.py-wrapped $out/libexec/rocm_smi/rsmiBindingsInit.py
> +      mv $out/libexec/rocm_smi/.rsmiBindings.py-wrapped $out/libexec/rocm_smi/rsmiBindings.py
> +    ''
> +    # workaround: propagate libdrm/ manually
> +    # rocmcxx doesn't automatically add buildInputs to isystem include path like
> +    # wrapper based toolchains, cmake files often don't find_package(rocm-smi) so
> +    # can't rely on cmake propagated interface
> +    # upstream have been shipping libdrm copied into /opt/rocm

I am upset about this.
