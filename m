From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Sun, 19 Apr 2026 13:16:12 +0000
Message-ID: <470035.rc3106880295@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735208955@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735208955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r3106880295
X-GitHub-Login: doronbehar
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

@kilyanni using `pkgsStatic` here will cause a mixture of musl & GNU stdlib derivations, which is considered dangerous (so I heard in the past). Have you considered using an overriden derivation of `zstd` with `--disable-shared` and `--enable-static` or something alike?
