From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Thu, 23 Apr 2026 00:51:51 +0000
Message-ID: <507139.rc3127690461@nixpkgs.nixlore.dev>
In-Reply-To: <507139.rc3042384747@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev> <507139.rc3042384747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#discussion_r3127690461
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -39,7 +39,37 @@ stdenv.mkDerivation {
> [...]
> +      done || true
> +    fi
> +
> +    # Sign executables inside any nested .app bundles (but not the bundles themselves)
> +    find "$appBundle/Contents" -path "*/Contents/MacOS/*" -type f | while read -r file; do
> +      if file "$file" 2>/dev/null | grep -q "Mach-O"; then
> +        codesign --force --sign - "$file"
> +      fi

I *think* I got this now!
