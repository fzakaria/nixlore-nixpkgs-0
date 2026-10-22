From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Thu, 22 Oct 2026 22:52:09 +0000
Message-ID: <574632.rc4354362742@nixpkgs.nixlore.dev>
In-Reply-To: <574632.rc4338553967@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev> <574632.rc4338553967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#discussion_r4354362742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    tqdm
> +  ];
> +
> +  nativeBuildInputs = [
> +    build
> +    ninja
> +    (lib.getBin cudaPackages.cuda_nvcc)
> +    writableTmpDirAsHomeHook

It's required at build time. I switched to just setting `FLASHINFER_WORKSPACE_BASE` instead.
