From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Tue, 07 Apr 2026 01:04:16 +0000
Message-ID: <507139.rc3042385124@nixpkgs.nixlore.dev>
In-Reply-To: <507139.patch.62a495430046@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev> <507139.patch.62a495430046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#discussion_r3042385124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -39,7 +39,37 @@ stdenv.mkDerivation {
> [...]
> +    find "$appBundle/Contents" -path "*/Contents/MacOS/*" -type f | while read -r file; do
> +      if file "$file" 2>/dev/null | grep -q "Mach-O"; then
> +        codesign --force --sign - "$file"
> +      fi
> +    done || true
> +
> +    # Note: We cannot sign the .app bundle directory itself with sigtool
> +    # The individual binaries are signed, which allows the app to run

```suggestion
```
