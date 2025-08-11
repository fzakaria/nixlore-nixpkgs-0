From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdenticon-cli: init at 3.3.0
Date: Mon, 11 Aug 2025 11:44:27 +0000
Message-ID: <432643.rc2266456841@nixpkgs.nixlore.dev>
In-Reply-To: <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
References: <432643@nixpkgs.nixlore.dev> <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432643#discussion_r2266456841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdenticon-cli/package.nix b/pkgs/by-name/jd/jdenticon-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    install -d "$out/lib/jdenticon/node_modules"
> +    cp -r node_modules/canvas-renderer  "$out/lib/jdenticon/node_modules"
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/jdenticon" \
> +      --add-flags "$out/lib/jdenticon/bin/jdenticon.js"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

```

Add `nix-update-script` and ensure the correct version is being built.
