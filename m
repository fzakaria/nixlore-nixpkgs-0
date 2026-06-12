From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 16:36:13 +0000
Message-ID: <531037.rc3404820554@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3404533660@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3404533660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404820554
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  coreutils,
> +  polkit-stdin-agent,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "run0-sudo-shim";

That is fair. Though removing the unwrapped is probably not as breaking as you think: the removed package alias would be compatible even in overrides.

There is also some funny behavior with run0 and path: https://github.com/NixOS/nixpkgs/issues/420570

Once that is fixed, a `--set PATH` may not be ideal anymore. I did however not look too much into how feasible a fix there would be.
