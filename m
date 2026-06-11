From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Thu, 11 Jun 2026 20:26:39 +0000
Message-ID: <525313.rc3398957451@nixpkgs.nixlore.dev>
In-Reply-To: <525313.r4480348145@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev> <525313.r4480348145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#discussion_r3398957451
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -48,9 +60,18 @@ let
> [...]
> +          (args.gradleFlags or [ ])
> +          ++ [ "-PGHIDRA_INSTALL_DIR=${ghidra}/lib/ghidra" ]
> +          ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +            "--max-workers=1"
> +            "--init-script"
> +            "${./darwin-javac-init.gradle}"
> +            "-PNIX_JAVAC=${jdk}/bin/javac"
> +          ];

Why does building on mac only allow for a single worker?
