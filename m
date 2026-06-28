From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: fix riscv64-linux build
Date: Sun, 28 Jun 2026 00:36:04 +0000
Message-ID: <525606.rc3487067221@nixpkgs.nixlore.dev>
In-Reply-To: <525606.rc3486727678@nixpkgs.nixlore.dev>
References: <525606@nixpkgs.nixlore.dev> <525606.rc3486727678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525606#discussion_r3487067221
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -485,14 +485,24 @@ stdenv.mkDerivation (
> [...]
> +        optionals
> +          (
> +            lib.versionAtLeast version "8.1"
> +            && lib.versionOlder version "8.1.1"
> +            && stdenv.hostPlatform.isRiscV64
> +          )
> +          [
> +            ./fix-fate-ffmpeg-filter-in-eof-8.1.patch

Would you mind opening an upstream PR? We don't want to carry the patch forever
