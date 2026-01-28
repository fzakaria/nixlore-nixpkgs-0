From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 16:07:40 +0000
Message-ID: <470035.rc2737375435@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735208955@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735208955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2737375435
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,331 @@
> [...]
> +
> +  buildInputs = [
> +    spirv-tools
> +    libxml2
> +    hwloc
> +    emhash
> +    parallel-hashmap
> +    pkgsStatic.zstd

Their CMake explicitly pulls in the static version. Not sure why they do that, but it means (barring patching) it won't make it past configure without.
Also should be noted that the build needs to output static libraries currently due to upstream issues: https://github.com/intel/llvm/issues/19060
