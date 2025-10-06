From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 01:02:01 +0000
Message-ID: <448889.rc2404763644@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.75895d79b2b1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.75895d79b2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404763644
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librespeed-rust/package.nix b/pkgs/by-name/li/librespeed-rust/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  postPatch = ''
> +    # error: linker `aarch64-linux-gnu-gcc` not found
> +    # rm .cargo/config.toml
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoLock.lockFile = ./Cargo.lock;

I might not be entirely up to date here, but I thought that vendoring lockfiles was something we didn't do in nixpkgs anymore? Would it work to just set `cargoHash` instead?
