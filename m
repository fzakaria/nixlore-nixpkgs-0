From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 19:17:30 +0000
Message-ID: <460374.rc2519501811@nixpkgs.nixlore.dev>
In-Reply-To: <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2519501811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -30,12 +30,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  '';
> 
> -  buildInputs = [ libseccomp ];
> +    substituteInPlace src/cpu-template-helper/build.rs \
> +      --replace-warn '"gcc"' "\"$CC\""
> +
> +    substituteInPlace src/seccompiler/build.rs \
> +      --replace-warn "/usr/local/lib" "${lib.getLib libseccomp}/lib"

```suggestion
      --replace-fail '"gcc"' "\"$CC\""

    substituteInPlace src/seccompiler/build.rs \
      --replace-fail "/usr/local/lib" "${lib.getLib libseccomp}/lib"
```
