From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Fri, 28 Nov 2025 00:49:25 +0000
Message-ID: <465636.rc2570214550@nixpkgs.nixlore.dev>
In-Reply-To: <465636.rc2570210494@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev> <465636.rc2570210494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#discussion_r2570214550
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -6,39 +6,59 @@
> [...]
>    nativeBuildInputs = [
>      pkg-config
> +    makeWrapper
>    ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +  buildInputs = [
> +    squashfsTools

Yup, `cargo-bundle` invokes it as a command:

https://github.com/burtonageo/cargo-bundle/blob/01ae2539d0d49384bc3f7d2d151dbda297f45abf/src/bundle/linux/appimage_bundle.rs#L48

But, hmm, linking may be unnecessary so I will try removing it now.
