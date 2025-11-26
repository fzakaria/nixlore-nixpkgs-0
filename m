From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_29: fix darwin build
Date: Wed, 26 Nov 2025 20:56:11 +0000
Message-ID: <465362.rc2566472268@nixpkgs.nixlore.dev>
In-Reply-To: <465362.rc2566460627@nixpkgs.nixlore.dev>
References: <465362@nixpkgs.nixlore.dev> <465362.rc2566460627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465362#discussion_r2566472268
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -42,14 +42,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      })
> +    ]
> +    ++ lib.optionals (lib.versions.major version == "29") [
> +      # fix temporary directory handling to avoid test failures on darwin
> +      # https://github.com/NixOS/nixpkgs/issues/464439
> +      (fetchpatch {
> +        url = "https://github.com/protocolbuffers/protobuf/commit/0e9d0f6e77280b7a597ebe8361156d6bb1971dca.patch";
> +        hash = "sha256-AP3IKXV2dI25U28U+ixWGHpiY4vQIRFHZP58+raZMmo=";

I have had this issue, ran `nix store fetch-url` and it gave me the right hash, and then kept working...

What do you get when running this?

$ nix store prefetch-file https://github.com/protocolbuffers/protobuf/commit/0e9d0f6e77280b7a597ebe8361156d6bb1971dca.patch 
Downloaded 'https://github.com/protocolbuffers/protobuf/commit/0e9d0f6e77280b7a597ebe8361156d6bb1971dca.patch' to '/nix/store/hzrhgqv1f8iw5mjcl6xzj3v4yvwmsvg8-0e9d0f6e77280b7a597ebe8361156d6bb1971dca.patch' (hash 'sha256-AP3IKXV2dI25U28U+ixWGHpiY4vQIRFHZP58+raZMmo=').
