From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: disable AWS if not available on the host platform
Date: Sat, 20 Sep 2025 22:59:30 +0000
Message-ID: <442710.rc2365862480@nixpkgs.nixlore.dev>
In-Reply-To: <442710.patch.368ed5d96ef2@nixpkgs.nixlore.dev>
References: <442710@nixpkgs.nixlore.dev> <442710.patch.368ed5d96ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442710#discussion_r2365862480
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -78,7 +78,11 @@ assert lib.assertMsg (
> [...]
>    enableStatic ? stdenv.hostPlatform.isStatic,
>    enableStrictLLVMChecks ? true,
> -  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  withAWS ?
> +    lib.meta.availableOn stdenv.hostPlatform aws-c-common
> +    && !enableStatic
> +    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  aws-c-common,

.. typo to add aws-c-common?
