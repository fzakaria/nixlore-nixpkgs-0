From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: re-init at 1.26.2
Date: Thu, 12 Feb 2026 21:36:24 +0000
Message-ID: <485640.rc2801171343@nixpkgs.nixlore.dev>
In-Reply-To: <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
References: <485640@nixpkgs.nixlore.dev> <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485640#discussion_r2801171343
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    patchelf --add-needed libGL.so.1 $out/opt/sparkle/sparkle
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

```nix
  passthru.updateScript = _experimental-update-script-combinators.sequence [
    (nix-update-script { })
    (nix-update-script {
      attrPath = "pkgsCross.aarch64-multiplatform.sparkle";
      extraArgs = [ "--version=skip" ];
    })
  ];
```
