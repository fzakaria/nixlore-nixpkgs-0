From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceoryx2-cli: init at 0.10.0
Date: Wed, 30 Sep 2026 08:24:16 +0000
Message-ID: <568388.rc4142445169@nixpkgs.nixlore.dev>
In-Reply-To: <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
References: <568388@nixpkgs.nixlore.dev> <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568388#discussion_r4142445169
X-GitHub-Login: GraysonTinker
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

Why are we excluding Windows here? (I vaguely recall that wrappers might not work yet, is that why? Or does the binary act differently when compiled for Windows?)
