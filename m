From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 12:57:21 +0000
Message-ID: <521761.rc3266436226@nixpkgs.nixlore.dev>
In-Reply-To: <521761.r4319056357@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.r4319056357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266436226
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
> @@ -20,9 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      openssl
> +  ];
> +  propagatedBuildInputs = [
>      libogg

Why is this needed? This also causes mass rebuilds, so you should target the `staging` branch.
