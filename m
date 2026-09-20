From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crx3rs: init at 0.2.1
Date: Sun, 20 Sep 2026 06:29:32 +0000
Message-ID: <564837.rc4056305897@nixpkgs.nixlore.dev>
In-Reply-To: <564837.rc4055276992@nixpkgs.nixlore.dev>
References: <564837@nixpkgs.nixlore.dev> <564837.rc4055276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564837#discussion_r4056305897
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

You're right. The Wiki is a bit [misleading there][wiki entry].

[wiki entry]: https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates#Setting_a_custom_for_prefixed_releases
