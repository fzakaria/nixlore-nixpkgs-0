From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 15:36:05 +0000
Message-ID: <532842.rc3486307397@nixpkgs.nixlore.dev>
In-Reply-To: <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486307397
X-GitHub-Login: griffi-gh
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

```suggestion
  checkFlags = [
    "--skip=quic::" # Failed to establish client connection
  ];
```

other tests pass, you only need to skip `quic::` ones for this
