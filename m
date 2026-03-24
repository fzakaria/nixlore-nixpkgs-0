From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg-tool: use structuredAttrs instead of passAsFile
Date: Tue, 24 Mar 2026 07:04:12 +0000
Message-ID: <502715.rc2979470400@nixpkgs.nixlore.dev>
In-Reply-To: <502715.patch.0df5dd775500@nixpkgs.nixlore.dev>
References: <502715@nixpkgs.nixlore.dev> <502715.patch.0df5dd775500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502715#discussion_r2979470400
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -173,6 +172,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postFixup = lib.optionalString doWrap ''
>      mv "$out/bin/vcpkg" "$out/bin/.vcpkg-wrapped"
> +    vcpkgWrapperPath="$TMPDIR/vcpkgWrapper"
> +    printf "%s" "$vcpkgWrapper" > "$vcpkgWrapperPath"

Can we simplify these 3 lines to 
```suggestion
    printf "%s" "$vcpkgWrapper" | install -Dm555 /dev/stdin "$out/bin/vcpkg"
```
?
