From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 19:28:27 +0000
Message-ID: <460374.rc2519529937@nixpkgs.nixlore.dev>
In-Reply-To: <460374.rc2519501811@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.rc2519501811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2519529937
X-GitHub-Login: usertam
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

Please see https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2519125754
