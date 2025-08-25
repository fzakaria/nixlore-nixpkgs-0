From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Mon, 25 Aug 2025 14:19:36 +0000
Message-ID: <434957.rc2298248134@nixpkgs.nixlore.dev>
In-Reply-To: <434957.r3151247749@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.r3151247749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2298248134
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -121,6 +121,30 @@ let
> [...]
> +          else if lib.hasPrefix "source" sourceRoot then
> +            lib.removePrefix "source" sourceRoot
> +          else
> +            sourceRoot
> +        ))
> +        "pubspec.yaml"
> +      ]
> +    );

This is a little awkward. It also may be inaccurate if the `sourceRoot` _environment variable_ is modified at build time before the `unpackPhase`, though admittedly I haven't ever seen that happen.

It may be more appropriate to move the Python script invocation into a setup hook rather than a dedicated derivation. That way:

- The script can find `pubspec.yaml` in the current directory, without worrying about `sourceRoot`
- Any patches to `pubspec.yaml` by the `patchPhase` or custom scripts don't need to be duplicated (which is currently missing from this implementation too)
