From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: fix riscv64-linux build
Date: Sat, 27 Jun 2026 20:55:16 +0000
Message-ID: <525606.rc3486763505@nixpkgs.nixlore.dev>
In-Reply-To: <525606.rc3486727678@nixpkgs.nixlore.dev>
References: <525606@nixpkgs.nixlore.dev> <525606.rc3486727678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525606#discussion_r3486763505
X-GitHub-Login: liberodark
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

Hi,

Sorry have not upstream this fix have only do that for fix build issue.

Best Regards
