From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libphonenumber: modernize, fix check logic, drop Boost dependency
Date: Mon, 28 Sep 2026 15:32:17 +0000
Message-ID: <567892.rc4124035385@nixpkgs.nixlore.dev>
In-Reply-To: <567892.patch.0b2cf06740ad@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev> <567892.patch.0b2cf06740ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892#discussion_r4124035385
X-GitHub-Login: jtojnar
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

Could you please add some more context to the commit message? It is not clear to me how enabling these two features is relevant to what the commit message describes as a simple refactoring.
