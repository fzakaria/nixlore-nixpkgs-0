From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use arm64 tarball on aarch64-linux
Date: Wed, 29 Apr 2026 10:19:32 +0000
Message-ID: <514163.rc3160199289@nixpkgs.nixlore.dev>
In-Reply-To: <514163.rc3159905598@nixpkgs.nixlore.dev>
References: <514163@nixpkgs.nixlore.dev> <514163.rc3159905598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514163#discussion_r3160199289
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -37,17 +37,28 @@ let
> [...]
> +    };
> +
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
> +      hash = "sha256-O4XBO0zlVRLobhcKfNKklOLbaVrIiMBgHhU8uFt3iBs=";
> +    };
> +
> +    aarch64-darwin = x86_64-darwin;

The Darwin '.dmg' is a universal image, so it bundles both x86-64 and aarch64 binaries.
```
> file --brief Obsidian.app/Contents/MacOS/Obsidian
Mach-O universal binary with 2 architectures: [x86_64:\012- Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>] [\012- arm64:\012- Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>]


> file --brief Obsidian.app/Contents/MacOS/obsidian-cli
Mach-O universal binary with 2 architectures: [x86_64:\012- Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>] [\012- arm64:\012- Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>]
```
