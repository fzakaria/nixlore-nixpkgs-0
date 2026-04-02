From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufbt: init at 0.2.6
Date: Thu, 02 Apr 2026 13:22:14 +0000
Message-ID: <504844.rc3028021221@nixpkgs.nixlore.dev>
In-Reply-To: <504844.patch.dae51edc78c6@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev> <504844.patch.dae51edc78c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844#discussion_r3028021221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  libz,
> +
> +  extraRuntimeDependencies ? [ ],
> +}:
> +# Wrap ufbt in an FHS wrapper as it dynamically downloads and executes toolchains
> +let
> +  version = "0.2.6";
> +  ufbt-unwrapped = callPackage ./ufbt-unwrapped.nix { inherit version; };

That's not going to be fun for automatic updates, tracking the version here and the hash over there. Might make sense to expose ufbt-unwrapped as a dedicated package and inherit its version here.
