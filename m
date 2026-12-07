From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 8.1.3 -> 8.1.4
Date: Mon, 07 Dec 2026 14:13:52 +0000
Message-ID: <598767.rc4826562787@nixpkgs.nixlore.dev>
In-Reply-To: <598767.patch.781d5a4ef980@nixpkgs.nixlore.dev>
References: <598767@nixpkgs.nixlore.dev> <598767.patch.781d5a4ef980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598767#discussion_r4826562787
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -525,8 +525,12 @@ stdenv.mkDerivation (
> [...]
>          })
>        ]
> -      ++ optionals (lib.versionAtLeast version "8") [
> -        # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
> +      ++ optionals (
> +        (lib.versionAtLeast version "8" && lib.versionOlder version "8.1.4")
> +        || (lib.versionAtLeast version "9" && lib.versionOlder version "9.0.3")
> +      ) [

Note: This is conflicting with changes already in staging and would require a manual staging merge
