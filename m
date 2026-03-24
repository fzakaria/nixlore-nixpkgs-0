From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Tue, 24 Mar 2026 09:39:13 +0000
Message-ID: <502650.rc2980255655@nixpkgs.nixlore.dev>
In-Reply-To: <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2980255655
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -2,37 +2,93 @@
> [...]
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (ui) pname;
> +      inherit pnpm;
> +      sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
> +      fetcherVersion = 3;
> +      hash = "sha256-fgqNaFQ4+uJxXzDJJq+D0+EFaLaYR+WUzi5kGq5ezjs=";
> +    };

Putting this near `src` will make version bumps hash diffs smaller, since the hashes will be closer to each other. Also it makes it more readable to see all the hashes of the package near each other.
