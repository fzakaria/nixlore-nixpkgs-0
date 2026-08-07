From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: retry bun install on flaky tarball downloads
Date: Fri, 07 Aug 2026 07:34:15 +0000
Message-ID: <549854.rc3734179913@nixpkgs.nixlore.dev>
In-Reply-To: <549854.patch.9756d579fa30@nixpkgs.nixlore.dev>
References: <549854@nixpkgs.nixlore.dev> <549854.patch.9756d579fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549854#discussion_r3734179913
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -61,17 +61,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +          --ignore-scripts \
> +          --no-progress \
> +          --os="*"; then
> +          break
> +        fi
> +
> +        if [ "$attempt" = 3 ]; then
> +          echo "bun install kept failing after $attempt attempts, giving up"

nit: Maybe add an `error: ` prefix so it is not missed in the build log?
