From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 21:53:02 +0000
Message-ID: <470035.rc2688245072@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2687831317@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2687831317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2688245072
X-GitHub-Login: kilyanni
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

This is actually somewhat non-trivial, as `unified-runtime` a bit below in the let block also depends on src.
It could all be moved inside, but even then overriding would still be finnicky because of the wrapping. I suppose something could probably be done via `makeScope` or `makeOverrideable`?

The vanilla LLVM derivation has `src` and co passed in as an input inside the derivation, something similar could work here maybe?
