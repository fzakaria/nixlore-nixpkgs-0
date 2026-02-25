From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 25 Feb 2026 06:07:21 +0000
Message-ID: <441878.rc2851048212@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc2508251502@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc2508251502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2851048212
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

Added `buildHomeAssistantTheme` in build-custom-theme. It sets `isHomeAssistantTheme`, copies `themes/` into the output, and defaults `meta.platforms`. Same idea as `buildHomeAssistantComponent`. The `material-you-theme` package now uses it.
