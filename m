From: "b5e596" <b5e596@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier-java: init at 2.9.2
Date: Thu, 11 Jun 2026 17:36:22 +0000
Message-ID: <522821.rc3397916125@nixpkgs.nixlore.dev>
In-Reply-To: <522821.patch.e1d5f76f905b@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev> <522821.patch.e1d5f76f905b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821#discussion_r3397916125
X-GitHub-Login: b5e596
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    #Out File
> +    cp -r dist $out/
> +
> +    makeBinaryWrapper "${lib.getExe prettier}" "$out/bin/prettier-java" \
> +      --set NODE_PATH "$out/lib/node_modules" \
> +      --add-flags "--plugin" \
> +      --add-flags "$out/dist/index.cjs"
> +  '';

According to the [manual](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#yarninstallhook-arguments-javascript-yarninstallhook) overriding `installPhase` disables `yarnInstallHook`. If this was intentional you should probably remove `yarnInstallHook` from the list of build inputs.

Also, always call `runHook preInstall` and `runHook postInstall` at the start of/at the end of the phase:

```nix
installPhase = ''
    runHook preInstall
    
    # other code here
    
    runHook postInstall
''
