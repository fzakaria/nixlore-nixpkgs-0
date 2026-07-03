From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: no separateDebugInfo for hosts without a platform
Date: Fri, 03 Jul 2026 15:04:24 +0000
Message-ID: <537404.rc3520673433@nixpkgs.nixlore.dev>
In-Reply-To: <537404.rc3515714216@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev> <537404.rc3515714216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404#discussion_r3520673433
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -127,7 +127,8 @@ let
>        ++ lib.optional static "etc";
>        setOutputFlags = false;
>        separateDebugInfo =
> -        !stdenv.hostPlatform.isDarwin
> +        !stdenv.hostPlatform.isNone

I’ll go with the `!= "picolibc"` for now
