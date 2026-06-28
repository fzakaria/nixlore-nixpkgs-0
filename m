From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Sun, 28 Jun 2026 16:00:58 +0000
Message-ID: <530895.rc3488148883@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3488148883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watt/package.nix b/pkgs/by-name/wa/watt/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # xtask doesn't support passing --target
> +  # but nix hooks expect the folder structure from when it's set
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.cargoShortTarget;
> +
> +  postInstall = ''
> +    # Install required files with the 'dist' task
> +    $out/bin/xtask dist --completions-dir $out/share/completions

That is not cross friendly and need to be gated behind a canExecute
