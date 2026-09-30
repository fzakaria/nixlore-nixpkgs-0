From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceoryx2-cli: init at 0.10.0
Date: Wed, 30 Sep 2026 08:56:46 +0000
Message-ID: <568388.rc4142749595@nixpkgs.nixlore.dev>
In-Reply-To: <568388.rc4142445169@nixpkgs.nixlore.dev>
References: <568388@nixpkgs.nixlore.dev> <568388.rc4142445169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568388#discussion_r4142749595
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceoryx2-cli/package.nix b/pkgs/by-name/ic/iceoryx2-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Tests mutate PATH; upstream runs tests with 1 thread via `.cargo/config.toml` which is not part
> +  # of the crates.io tarball
> +  dontUseCargoParallelTests = true;
> +
> +  # `iox2 <command>` only looks for `iox2-<command>` in PATH. Keep the commands of this package in
> +  # libexec and put that on PATH, so they are found without being installed into a profile and
> +  # are not listed twice when they are
> +  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''

This fix is specific to nix (when not installed as profile) and the workaround is not required on windows since it's just a cross-compile target. Maybe I should make the comment more precise?
