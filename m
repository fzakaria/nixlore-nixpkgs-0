From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 21:58:33 +0000
Message-ID: <470035.rc2738790043@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735233355@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735233355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2738790043
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,331 @@
> [...]
> +      rocmGpuTargets
> +      nativeCpuSupport
> +      ;
> +  };
> +in
> +# Tip: This build plays nice with ccacheStdenv.
> +#      Replace stdenv here to make debugging less tedious.
> +stdenv.mkDerivation (finalAttrs: {

Splitting is good since it helps with cross compilation. It also makes building multiple derivations a bit nicer. There's also the reduction of people's closures.

You can also leverage the existing LLVM infra which makes the size of this PR smaller and more maintainable.
