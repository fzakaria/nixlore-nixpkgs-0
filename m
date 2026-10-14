From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Wed, 14 Oct 2026 14:48:05 +0000
Message-ID: <572291.rc4272338695@nixpkgs.nixlore.dev>
In-Reply-To: <572291@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4272338695
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
> @@ -26,7 +26,7 @@ rustPlatform.buildRustPackage {
>    # reqwest initializes its rustls client in tests and needs a CA bundle.
>    nativeCheckInputs = [ cacert ];
>  
> -  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
>      # Avoid nondeterministic LC_UUIDs emitted by ld64 on arm64.

LC_UUIDs are generated deterministically. If they change from build to build, the build itself is not deterministic. </rant>
