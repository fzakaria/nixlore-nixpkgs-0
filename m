From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 14 Oct 2026 18:45:33 +0000
Message-ID: <569770.rc4274866393@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4268392772@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4268392772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4274866393
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +        lib.makeLibraryPath [ wayland ]
> +      } \\"}
> +      --set OPENCODE_DISABLE_AUTOUPDATE true
> +
> +    ln -s opencode $out/bin/opencode2
> +
> +    install -Dm644 cli.json $out/share/cli.json
> +    ln -s cli.json $out/share/config.json

Good catch, thanks! Bumped to 2.0.27 where config.json is available, and now installing all 3 distinct schemas into $out/share/ and exporting them via passthru.jsonschema.
