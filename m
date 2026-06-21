From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcp6c: 0-unstable-2026-01-25 -> 0-unstable-2026-06-27, set main program and structuredAttrs
Date: Sun, 21 Jun 2026 23:20:51 +0000
Message-ID: <448311.rc3449212979@nixpkgs.nixlore.dev>
In-Reply-To: <448311.rc3424602651@nixpkgs.nixlore.dev>
References: <448311@nixpkgs.nixlore.dev> <448311.rc3424602651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448311#discussion_r3449212979
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
> @@ -24,13 +25,17 @@ stdenv.mkDerivation {
>      "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    defaultScript = "${finalAttrs.src}/odhcp6c-example-script.sh";

i mean specifically this `passthru.defaultScript` attribute.
Also, should not the script be available in `finalAttrs.finalPackage`?
