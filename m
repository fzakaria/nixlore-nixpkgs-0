From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: 0.8.0 -> 0.9.0
Date: Fri, 28 Aug 2026 00:19:46 +0000
Message-ID: <556816.rc3876856328@nixpkgs.nixlore.dev>
In-Reply-To: <556816.patch.a44ee47c4246@nixpkgs.nixlore.dev>
References: <556816@nixpkgs.nixlore.dev> <556816.patch.a44ee47c4246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556816#discussion_r3876856328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
> @@ -60,8 +61,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
>  
> +    # The GUI shells out to xdg-open for its Help links; hosts without
> +    # xdg-utils would otherwise fail the spawn silently.
>      wrapProgram $out/bin/spectral \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}"
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}" \
> +      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"

```suggestion
      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
```
