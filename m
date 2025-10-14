From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-mlir: init at 0.4.0.dev20250920
Date: Tue, 14 Oct 2025 13:46:14 +0000
Message-ID: <444813.rc2429266293@nixpkgs.nixlore.dev>
In-Reply-To: <444813.patch.4be766dae854@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev> <444813.patch.4be766dae854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813#discussion_r2429266293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-mlir/package.nix b/pkgs/by-name/tt/tt-mlir/package.nix
> @@ -0,0 +1,393 @@
> [...]
> +      cp -r ${tt-metal}/lib build/lib
> +      chmod -R u+w build
> +
> +      # For some reason, CMake wants to prefix things in the build directory
> +      # even if they live in the nix store.
> +      mkdir -p build/nix
> +      ln -s /nix/store build/nix/store
> +      popd

That sounds like the cmake files are wrong and have some extra prefix.
