From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnice: 0.1.23 -> 0.1.24
Date: Mon, 14 Sep 2026 00:39:22 +0000
Message-ID: <561344.rc4001464871@nixpkgs.nixlore.dev>
In-Reply-To: <561344.patch.2ba30f5255bd@nixpkgs.nixlore.dev>
References: <561344@nixpkgs.nixlore.dev> <561344.patch.2ba30f5255bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561344#discussion_r4001464871
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -65,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace docs/reference/libnice/meson.build \
>        --replace-fail "version: '<1.30', " ""
> +  ''
> +  # Manually remove failing tests until we have disabledTests for meson
> +  # The failures are due to the sandbox restricting network sockets
> +  + lib.optionalString finalAttrs.finalPackage.doCheck ''

is there any particular reason to make the patching itself conditional? it doesn't affect closure size or anything like that, so i see no reason not to unconditionally patch, and it helps avoid having separate code paths when not necessary.
