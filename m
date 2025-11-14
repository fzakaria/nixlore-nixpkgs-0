From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Fri, 14 Nov 2025 04:42:12 +0000
Message-ID: <460374.rc2525722186@nixpkgs.nixlore.dev>
In-Reply-To: <460374.rc2519501811@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.rc2519501811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2525722186
X-GitHub-Login: vkryachko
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

To me it's a trade off between how easy it is to (auto)update the package versus how strict we want to be about what patches must succeed. In some sense all 3 patches are required to make the package build successfully and if some patches are no longer needed and issue a warning but the package builds, it's fine. In this vain I like "warn" over "fail" although overtime "warn" will introduce tech debt that needs cleaning up.

> but there is really no need to dwell on this issue

+1, I think the issue being fixes with the PR is far more important than "warn" vs "fail". I prefer we merge as is and revisit the topic separately.
