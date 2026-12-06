From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Sun, 06 Dec 2026 09:16:33 +0000
Message-ID: <590449.rc4816070562@nixpkgs.nixlore.dev>
In-Reply-To: <590449.rc4813894988@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev> <590449.rc4813894988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#discussion_r4816070562
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -61,26 +63,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # `gradle.fetchDeps` doesn't seem to pick up a few integrations here
>      # Thankfully that's fine, since it's only for development
>      ./remove-spotless.patch
> +
> +    # The apps sandbox doesn't propagate env vars like `LD_LIBRARY_PATH` by default.
> +    # They are crucial for Minecraft to find the correct system libraries on NixOS.
> +    # Upstream Tracking: https://github.com/modrinth/code/issues/8540
> +    ./passthrough-environment.patch

The issue already mentions both problems `Pass through LD_LIBRARY_PATH` and `Grant /run/opengl-driver` but sure. I went ahead and created https://github.com/modrinth/code/pull/8567 just in case but I'm sure the team already has all of the fixes on radar / will merge their own fixes instead.
