From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Tue, 02 Sep 2025 12:08:08 +0000
Message-ID: <434028.rc2315883635@nixpkgs.nixlore.dev>
In-Reply-To: <434028.rc2315287637@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.rc2315287637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2315883635
X-GitHub-Login: NyCodeGHG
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

good question, I'm not exactly sure where I copied this from
