From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: make "testing patched programs" build output more useful
Date: Thu, 27 Nov 2025 12:19:42 +0000
Message-ID: <441915.rc2568398590@nixpkgs.nixlore.dev>
In-Reply-To: <441915.patch.dac30f5f49b4@nixpkgs.nixlore.dev>
References: <441915@nixpkgs.nixlore.dev> <441915.patch.dac30f5f49b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441915#discussion_r2568398590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -224,6 +224,7 @@ let
>          if [ -z "${toString (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform)}" ]; then
>          # Make sure that the patchelf'ed binaries still work.
>          echo "testing patched programs..."
> +        set -x

We definitely should unset this again after we are done with testing
