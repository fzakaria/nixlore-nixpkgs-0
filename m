From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Fri, 29 May 2026 11:24:07 +0000
Message-ID: <493004.rc3323986276@nixpkgs.nixlore.dev>
In-Reply-To: <493004.patch.341ec4198d06@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev> <493004.patch.341ec4198d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#discussion_r3323986276
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -240,7 +245,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # source along with all the scripts patched in `postPatch` above.
> +  # `patchShebangs` at that stage causes the host intended wcurl script to get
> +  # the buildPlatform's runtimeShell shebang, instead of the hostPlatform's. To
> +  # make sure this doesn't happen we disallow it, and fix it above in the
> +  # postInstall, and also with the conditional hostPlatform's
> +  # runtimeShellPackage added in buildInputs.
> +  + lib.optionalString isCross ''
> +    patchShebangs --host "''${!outputBin}/bin"

Updated this to `--update` in last force push.
