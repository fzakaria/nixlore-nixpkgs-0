From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: set CPE
Date: Sun, 06 Dec 2026 08:54:37 +0000
Message-ID: <594263.rc4815981471@nixpkgs.nixlore.dev>
In-Reply-To: <594263.rc4726140588@nixpkgs.nixlore.dev>
References: <594263@nixpkgs.nixlore.dev> <594263.rc4726140588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594263#discussion_r4815981471
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -588,5 +588,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # error: ‘isnanf’ was not declared in this scope
>      broken = !atLeast11 && stdenv.hostPlatform.isMusl;
> +
> +    identifiers.cpeParts = {
> +      product = "openjdk";
> +      vendor = "oracle";
> +      inherit version;
> +      update = "*";

I think it would be easiest to not set it for JDK 8.
