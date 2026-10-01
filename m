From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libphonenumber: modernize, fix check logic, drop Boost dependency
Date: Thu, 01 Oct 2026 16:26:18 +0000
Message-ID: <567892.rc4157850224@nixpkgs.nixlore.dev>
In-Reply-To: <567892.rc4124035385@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev> <567892.rc4124035385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892#discussion_r4157850224
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
> @@ -51,39 +47,55 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    assert lib.assertMsg (
> +      finalAttrs.finalPackage.doCheck -> generateMetadata
> +    ) "libphonenumber tests require generateMetadata to be true";
> +    lib.mapAttrsToList lib.cmakeBool {
> +      REGENERATE_METADATA = generateMetadata;
> +
> +      BUILD_GEOCODER = true;
> +      USE_ALTERNATE_FORMATS = true;

Sure, will do, probably makes sense to move these to another commit.
The short version is that the rationale is similar to what I commented on in the libcamera thread, in this case another reason is to document that we explicitly want to build a specific configuration.
