From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Sat, 07 Mar 2026 22:06:40 +0000
Message-ID: <491148.rc2900682904@nixpkgs.nixlore.dev>
In-Reply-To: <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2900682904
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    maintainers = with lib.maintainers; [ dstremur ];
> +    license = lib.licenses.unfree;
> +    # LLR links against gwnum.a which is part of the proprietary gwnum library,
> +    # making the resulting binary unfree even though the LLR source code itself
> +    # may have different licensing terms.
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "llr";

Have you tried adding
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
doInstallCheck = true;
```
?
