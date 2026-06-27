From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:26:22 +0000
Message-ID: <532842.rc3486378206@nixpkgs.nixlore.dev>
In-Reply-To: <532842.rc3486307397@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.rc3486307397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486378206
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  # This is a workaround; otherwise, these two --cfg flags get lost due to
> +  # cargoSetupHook's rustflags logic.
> +  env.RUSTFLAGS = "--cfg tokio_unstable --cfg uuid_unstable -Cforce-frame-pointers=yes";
> +
> +  # TODO: The tests seem to require some external setup to work.
> +  doCheck = false;

Failed for me here:
```
tests::sync_entry_point_returns_zero_on_success
```
