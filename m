From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Thu, 26 Feb 2026 17:22:53 +0000
Message-ID: <492023.rc2860337688@nixpkgs.nixlore.dev>
In-Reply-To: <492023.patch.f83cd5b0ac27@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev> <492023.patch.f83cd5b0ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023#discussion_r2860337688
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -699,6 +699,15 @@ in
>        environment = {
>          CONFIG_FILE = "/run/frigate/frigate.yml";
>          HOME = "/var/lib/frigate";
> +        # Extract libavformat version in the same way Docker scripts in frigate directory do. This
> +        # environment variable changes the flags given to `ffmpeg` improving compatibility.
> +        LIBAVFORMAT_VERSION_MAJOR = lib.strings.trim (
> +          builtins.readFile (

This looks like import-from-derivation to me. Is that forbidden in nixpkgs, but allowed in NixOS, or was this missed during review?
