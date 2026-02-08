From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Sun, 08 Feb 2026 21:10:03 +0000
Message-ID: <427694.rc2779857483@nixpkgs.nixlore.dev>
In-Reply-To: <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev> <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#discussion_r2779857483
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -598,5 +645,30 @@ in
> [...]
> +            docker.succeed("cat ${signatureTests.imageWithoutSigs} | docker load")
> +            docker.fail("docker run --rm image-without-sigs:latest ${pkgs.nix}/bin/nix store verify --all --sigs-needed 1")
> +            docker.succeed("docker image rm image-without-sigs:latest")
> +
> +            dockerBuild.fail("nix-build --option sandbox true -A imageWithSigs -o imageWithSigs ${pkgs.path}/nixos/tests/docker-tools-build.nix")
> +            dockerBuild.succeed("nix-build -A imageWithSigs -o imageWithSigs ${pkgs.path}/nixos/tests/docker-tools-build.nix")
> +            dockerBuild.succeed("cat ./imageWithSigs | docker load")
> +            dockerBuild.fail("docker run --rm image-with-sigs:latest ${pkgs.nix}/bin/nix store verify --all --sigs-needed 1")

Why should this fail?
