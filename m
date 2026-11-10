From: "nolight132" <nolight132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 19:23:00 +0000
Message-ID: <585536.rc4529452497@nixpkgs.nixlore.dev>
In-Reply-To: <585536.rc4527825249@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.rc4527825249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4529452497
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    repo = "whisper.cpp";
> +    rev = "v1.9.3";
> +    hash = "sha256-vro0I3t6IZ0lDJJjAveTkupLHKdVSaX4KhhWvwpya/g=";
> +  };
> +
> +  cmakeFlags =
> +    lib.mapAttrsToList lib.cmakeFeature {
> +      "VICINAE_GIT_TAG" = "v${finalAttrs.version}";

Sure, I will just go with `"VICINAE_GIT_TAG" = finalAttrs.src.tag;` then.
