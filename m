From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 19:33:12 +0000
Message-ID: <470035.rc2687831317@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2687831317
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,350 @@
> [...]
> +  nativeCpuSupport ? true,
> +  enableManpages ? true,
> +}:
> +let
> +  version = "unstable-2025-11-14";
> +  date = "20251114";
> +  llvmMajorVersion = "22";
> +  src = fetchFromGitHub {

move `src` into `finalAttrs` so that we can do a global override of the source
