From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Wed, 10 Jun 2026 12:31:21 +0000
Message-ID: <519431.rc3388278988@nixpkgs.nixlore.dev>
In-Reply-To: <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev> <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#discussion_r3388278988
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -223,30 +224,48 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    + lib.optionalString stdenv.targetPlatform.isDarwin ''
> +      cp -r "${firefox-esr-140-unwrapped}/Applications/Firefox ESR.app" app/xulrunner/Firefox.app
> +    ''
> +    + lib.optionalString (!stdenv.targetPlatform.isDarwin) ''
> +      cp -r "${firefox-esr-140-unwrapped}/lib/firefox" "app/xulrunner/firefox-${stdenv.targetPlatform.parsed.kernel.name}-${
> +        lib.replaceString "aarch64" "arm64" stdenv.targetPlatform.parsed.cpu.name
> +      }"
> +    ''

The destination directory name is derived from `stdenv.targetPlatform.parsed.cpu.name` with only an `aarch64`→`arm64` mapping, but this PR introduces `zoteroArch` to map platforms to Zotero’s expected arch names (e.g., `x86_64`→`x64`, `x86_32`→`i686`). As written, x86_64 will still produce a `...-x86_64` suffix here, which is likely inconsistent with the rest of the build that now uses `-a ${zoteroArch ...}`. Recommend using `zoteroArch stdenv.targetPlatform` for the firefox directory suffix as well to keep naming consistent and avoid mismatched lookup paths.
