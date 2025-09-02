From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Tue, 02 Sep 2025 08:15:01 +0000
Message-ID: <434028.rc2315287637@nixpkgs.nixlore.dev>
In-Reply-To: <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2315287637
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/clippy-wrapper.nix b/pkgs/development/compilers/rust/clippy-wrapper.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +runCommand "${clippy-unwrapped.pname}-wrapper-${clippy-unwrapped.version}"
> +  {
> +    preferLocalBuild = true;
> +    strictDeps = true;
> +    inherit (clippy-unwrapped) outputs;
> +
> +    depsBuildBuild = [ makeWrapper ];

Why not nativeBuildInputs like usual?
