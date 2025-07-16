From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: only include whisper when transcription is enabled
Date: Wed, 16 Jul 2025 00:13:38 +0000
Message-ID: <425604.rc2208936575@nixpkgs.nixlore.dev>
In-Reply-To: <425604.rc2208863929@nixpkgs.nixlore.dev>
References: <425604@nixpkgs.nixlore.dev> <425604.rc2208863929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425604#discussion_r2208936575
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -164,7 +164,33 @@ in
> [...]
> -      type = settingsFormat.type;
> +      type = lib.types.submodule (
> +        { config, ... }:
> +        {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            video_transcription = {
> +              enabled = lib.mkOption {

These are options defined in PeerTube, so the names can't be changed.
