From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Wed, 10 Jun 2026 12:38:42 +0000
Message-ID: <519431.rc3388329298@nixpkgs.nixlore.dev>
In-Reply-To: <519431.rc3388278988@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev> <519431.rc3388278988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#discussion_r3388329298
X-GitHub-Login: Mynacol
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

The existing code works, and Zotero actually wants e.g. `x86_64` here...
