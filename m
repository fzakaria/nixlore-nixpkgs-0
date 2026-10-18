From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: enable PipeWire audio driver on Linux
Date: Sun, 18 Oct 2026 08:35:16 +0000
Message-ID: <575336.rc4306360844@nixpkgs.nixlore.dev>
In-Reply-To: <575336.patch.36887800e8c4@nixpkgs.nixlore.dev>
References: <575336@nixpkgs.nixlore.dev> <575336.patch.36887800e8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575336#discussion_r4306360844
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
> @@ -78,6 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "LAME"
>      "UTF8CPP"
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    # Upstream defaults this to OFF outside their CI builds
> +    (lib.cmakeBool "MUSE_MODULE_AUDIO_PIPEWIRE" true)

How about `(lib.cmakeBool "MUSE_MODULE_AUDIO_PIPEWIRE" stdenv.hostPlatform.isLinux)`? Move it upwards as well please.
