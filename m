From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 14:42:32 +0000
Message-ID: <517800.rc3209408979@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3209408979
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -166,6 +166,9 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail '"afterPack": "scripts/after-pack.mjs",' "" \
>        --replace-fail '"sign": "scripts/sign-macos.mjs",' "" \
>        --replace-fail '"afterAllArtifactBuild": "scripts/after-all-artifact-build.mjs",' ""
> +  ''
> +  + lib.optionalString (!withAppleEmojis) ''
> +    rm fonts/emoji.woff2

We can't do that in `postPatch`, the point of removing apple emojis before fetching pnpm deps was to avoid caching them by hydra during build for legal reasons. We need to remove this file in `postFetch` in `src`. To avoid having two hashes we should do this unconditionally and then fetch it separately with `fetchurl { url = "https://github.com/signalapp/Signal-Desktop/raw/refs/tags/v${version}/fonts/emoji.woff2"; }` and then copy it here in postPatch. I think `nix-update --subpackage` will be able to update it but I haven't tried it yet.
