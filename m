From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Thu, 19 Mar 2026 14:28:12 +0000
Message-ID: <495836.rc2960458546@nixpkgs.nixlore.dev>
In-Reply-To: <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev> <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#discussion_r2960458546
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -37,15 +42,22 @@ let
> [...]
> +    nativeBuildInputs =
> +      lib.optionals (lib.versionAtLeast version "9.0") [
> +        # Only used to detect the presence of zlib. Could be replaced with a stub.
> +        zip
> +      ]
> +      ++ lib.optional (
> +        !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform
> +      ) deterministic-host-uname

this is a general cross-build fix
