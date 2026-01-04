From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripe-sync-engine: init at 0.48.1
Date: Sun, 04 Jan 2026 17:15:27 +0000
Message-ID: <476397.rc2659804953@nixpkgs.nixlore.dev>
In-Reply-To: <476397.patch.c44b8ccc5f9c@nixpkgs.nixlore.dev>
References: <476397@nixpkgs.nixlore.dev> <476397.patch.c44b8ccc5f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476397#discussion_r2659804953
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripe-sync-engine/package.nix b/pkgs/by-name/st/stripe-sync-engine/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    #!/usr/bin/env bash
> +    cd $out/lib/stripe-sync-engine/packages/fastify-app
> +    exec ${nodejs_22}/bin/node dist/src/server.js "\$@"
> +    EOF
> +        chmod +x $out/bin/stripe-sync-engine
> +
> +        runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/stripe-sync-engine

    cp -r packages $out/lib/stripe-sync-engine/
    cp -r node_modules $out/lib/stripe-sync-engine/
    cp package.json $out/lib/stripe-sync-engine/

    mkdir -p $out/bin
    cat > $out/bin/stripe-sync-engine <<EOF
    #!/usr/bin/env bash
    cd $out/lib/stripe-sync-engine/packages/fastify-app
    exec ${lib.getExe nodejs_22} dist/src/server.js "\$@"
    EOF
    chmod +x $out/bin/stripe-sync-engine

    runHook postInstall
  '';
```
