From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] e-imzo: fix missing libudev & system on boot error message
Date: Fri, 16 Jan 2026 17:07:11 +0000
Message-ID: <478414.rc2699301243@nixpkgs.nixlore.dev>
In-Reply-To: <478414.patch.16d99b39c8b4@nixpkgs.nixlore.dev>
References: <478414@nixpkgs.nixlore.dev> <478414.patch.16d99b39c8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478414#discussion_r2699301243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -37,7 +30,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper ${jre8}/bin/java $out/bin/e-imzo \
> +      --set LD_LIBRARY_PATH "${
> +        lib.makeLibraryPath [
> +          udev
> +          pcsclite
> +        ]
> +      }" \
> +      --add-flags "-Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" \

```suggestion
      --add-flags "-Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" \
```
the variable beings with a dot.
