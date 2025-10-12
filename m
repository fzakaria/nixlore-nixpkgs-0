From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 03:01:36 +0000
Message-ID: <448561.rc2423303919@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423303919
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +          # Used to check if there's enough disk space
> +          bc
> +          bubblewrap
> +
> +          autoPatchelfHook
> +
> +          # For patchShebangs
> +          python3

> [!NOTE]
> This is a non-blocking review comment.

Since the `patchShebangsAuto` hook runs in the fixup phase, shouldn't Python be included in `buildInputs` instead? That is, the hook should use Python from `pkgsHostTarget` and not `pkgsBuildHost` (handled for us by putting it in `buildInputs`).
