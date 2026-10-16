From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openlogi: 0.6.25 -> 0.8.14
Date: Fri, 16 Oct 2026 16:57:15 +0000
Message-ID: <573733.rc4297137578@nixpkgs.nixlore.dev>
In-Reply-To: <573733.rc4271914146@nixpkgs.nixlore.dev>
References: <573733@nixpkgs.nixlore.dev> <573733.rc4271914146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733#discussion_r4297137578
X-GitHub-Login: tomasz-feliksik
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

bumped to 0.8.14 and the patch is gone, in d32c257.
Upstream now writes the minimum macOS version and the openlogi:// scheme into Info.plist itself, so the package adds those too.
