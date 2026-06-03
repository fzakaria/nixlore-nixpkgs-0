From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-3: init at 3.0.0-unstable-2026-06-02
Date: Wed, 03 Jun 2026 22:43:13 +0000
Message-ID: <527550.rc3352347615@nixpkgs.nixlore.dev>
In-Reply-To: <527550.patch.8bbc6640e765@nixpkgs.nixlore.dev>
References: <527550@nixpkgs.nixlore.dev> <527550.patch.8bbc6640e765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527550#discussion_r3352347615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn-3/default.nix b/pkgs/development/python-modules/flash-attn-3/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    '';
> +
> +  preConfigure = ''
> +    export MAX_JOBS="$NIX_BUILD_CORES"
> +    export NVCC_THREADS=2
> +  '';
> +
> +  env = lib.optionalAttrs cudaSupport {

Just drop this conditional? We are depending on nvcc/cudart unconditionally anyway.
