From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exult: modernize
Date: Thu, 12 Nov 2026 13:04:02 +0000
Message-ID: <586923.rc4550784194@nixpkgs.nixlore.dev>
In-Reply-To: <586923.rc4547533610@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev> <586923.rc4547533610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923#discussion_r4550784194
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
> @@ -44,26 +61,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [
> -      "--use-github-releases"
> -      "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$"
> -    ];
> +  passthru = {
> +    audioPack = fetchzip {
> +      url = "mirror://sourceforge/exult/exult-data/exult_audio.zip";

One does not exist, but this audio pack essentially has never changed in like ~16 years or something crazy. If they move their data to GitHub or elsewhere, I'll be sure to update it.
