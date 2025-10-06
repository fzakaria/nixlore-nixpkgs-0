From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 19:14:31 +0000
Message-ID: <448889.rc2408069751@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.75895d79b2b1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.75895d79b2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2408069751
X-GitHub-Login: jfly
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

```suggestion
  # Remove vendored lockfile once <https://github.com/librespeed/speedtest-rust/pull/29> lands.
  cargoLock.lockFile = ./Cargo.lock;
```
