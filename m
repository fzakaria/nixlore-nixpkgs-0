From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 05 Oct 2026 21:26:56 +0000
Message-ID: <569770.rc4188999054@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4188999054
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -142,73 +132,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          fi
> -      fi
> -    '
> -
> -    install -Dm644 ${models-dev.jsonschema} $out/share/model-schema.json
> -    install -Dm644 config.json $out/share/config.json
> -    install -Dm644 tui.json $out/share/tui.json
> -    install -Dm644 ../web/public/theme.json $out/share/theme.json

Would be great to still generate and export these via `passthru`. They are used in the home-manager module for schema validation. See https://github.com/nix-community/home-manager/blob/aa23f720d022187228bc264f759aef6b80233bcf/modules/programs/opencode.nix#L559-L595.
