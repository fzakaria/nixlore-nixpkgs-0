From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:17:55 +0000
Message-ID: <506150.rc3032486377@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032486377
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  testers,
> +  zlib,
> +}:
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let
> +    mpmPlatform = if stdenv.hostPlatform.isLinux then "glnxa64" else "maca64";
> +  in

`mpmPlatform` is chosen only by OS (`isLinux` vs "maca64"), but the upstream download paths are architecture-specific (e.g. Intel mac is typically `maci64`, Apple Silicon is `maca64`; Linux `glnxa64` is x86_64). With the current logic, builds on `x86_64-darwin` and `aarch64-linux` will fetch a binary for the wrong architecture and then likely fail at runtime. Please make `mpmPlatform` depend on both OS and CPU arch (and update hashes accordingly), or restrict `meta.platforms` to the actually supported systems.
