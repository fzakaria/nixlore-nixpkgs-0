From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Wed, 02 Sep 2026 09:37:56 +0000
Message-ID: <553976.rc3912744794@nixpkgs.nixlore.dev>
In-Reply-To: <553976.rc3908465905@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.rc3908465905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3912744794
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
> @@ -3,13 +3,19 @@
> [...]
>      brotliSupport = true;
>      http3Support = true;
>      idnSupport = true;
>      pslSupport = true;
> +    scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
>      zstdSupport = true;
> +
> +    gssSupport = !(curlMinimal.override { gssSupport = true; }).meta.broken;

> I think the definitions of `curl` and `curlMinimal` are backwards, honestly, and it'd make more sense to define `curlMinimal` as being `curl` plus overrides to disable a bunch of features.

Took your refactoring idea to https://github.com/NixOS/nixpkgs/pull/559058
