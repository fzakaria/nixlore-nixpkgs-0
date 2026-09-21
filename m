From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crx3rs: init at 0.2.1
Date: Mon, 21 Sep 2026 16:15:07 +0000
Message-ID: <564837.rc4064075018@nixpkgs.nixlore.dev>
In-Reply-To: <564837.rc4055276992@nixpkgs.nixlore.dev>
References: <564837@nixpkgs.nixlore.dev> <564837.rc4055276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564837#discussion_r4064075018
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crx3rs/package.nix b/pkgs/by-name/cr/crx3rs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-e+sVyE2O1iYDOgN/vJfH2gwLE87T3E0TF7RdeCTLHhg=";
> +
> +  env.PROTOC = lib.getExe' protobuf "protoc";
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=v([\\d.]+)" ];

Good to know! I removed the redundant extraArgs and confirmed that `nix-update` works without it.
