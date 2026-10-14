From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openlogi: 0.6.25 -> 0.8.14
Date: Wed, 14 Oct 2026 14:12:50 +0000
Message-ID: <573733.rc4271914146@nixpkgs.nixlore.dev>
In-Reply-To: <573733.patch.d32c25738e56@nixpkgs.nixlore.dev>
References: <573733@nixpkgs.nixlore.dev> <573733.patch.d32c25738e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733#discussion_r4271914146
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -11,60 +12,60 @@
> [...]
> -    # EPERM before the binary runs. Strip it — tests don't need the bundle.
> +    # Drop the dev-only macOS cargo runner; it re-bundles test binaries and fails in the sandbox.
>      substituteInPlace .cargo/config.toml \
> -      --replace-fail 'runner = "scripts/cargo-run-macos.sh"' ""
> +      --replace-fail 'runner = ".cargo/run-macos.sh"' ""
> +  ''
> +  # cargo-bundle 0.12 rejects the flat osx_* keys. Drop on the next bump
> +  # (removed upstream in AprilNEA/OpenLogi@b98fa46).

Instead of this one, could you apply that patch/commit here for the package.
