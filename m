From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Sun, 08 Feb 2026 21:11:35 +0000
Message-ID: <427694.rc2779861371@nixpkgs.nixlore.dev>
In-Reply-To: <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev> <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#discussion_r2779861371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -598,5 +645,30 @@ in
> [...]
> +            docker.fail("docker run --rm layered-image-without-sigs:latest ${pkgs.nix}/bin/nix store verify --all --sigs-needed 1")
> +            docker.succeed("docker image rm layered-image-without-sigs:latest")
> +
> +            dockerBuild.fail("nix-build --option sandbox true -A layeredImageWithSigs -o layeredImageWithSigs ${pkgs.path}/nixos/tests/docker-tools-build.nix")
> +            dockerBuild.succeed("nix-build -A layeredImageWithSigs -o layeredImageWithSigs ${pkgs.path}/nixos/tests/docker-tools-build.nix")
> +            dockerBuild.succeed("./layeredImageWithSigs | docker load")
> +            dockerBuild.fail("docker run --rm layered-image-with-sigs:latest ${pkgs.nix}/bin/nix store verify --all --sigs-needed 1")
> +            dockerBuild.succeed("docker image rm layered-image-with-sigs:latest")

I don't see a successful `docker run`. Is that intentional?
