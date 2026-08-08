From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 16:21:42 +0000
Message-ID: <550244.rc3741064302@nixpkgs.nixlore.dev>
In-Reply-To: <550244.r4889151916@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.r4889151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741064302
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      -exec rm -rf {} +
> +    find "$packageDir/node_modules/zeromq/build/linux" \
> +      -mindepth 1 -maxdepth 1 -type d ! -name "${zeroMqArch}" \
> +      -exec rm -rf {} +
> +    find "$packageDir/node_modules/zeromq/build/linux/${zeroMqArch}/node" \
> +      -mindepth 1 -maxdepth 1 -type d -name 'musl-*' \
> +      -exec rm -rf {} +
> +  '';

That cleanup is useful on all platforms

```suggestion
  # Keep only the host platform binaries shipped by ZeroMQ's npm package.
  zeroMqOS = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
  zeroMqArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";

  zeroMqCleanupPhase = ''
    find "$packageDir/node_modules/zeromq/build" \
      -mindepth 1 -maxdepth 1 -type d ! -name "${zeroMqOS}" \
      -exec rm -rf {} +
    find "$packageDir/node_modules/zeromq/build/${zeroMqOS}" \
      -mindepth 1 -maxdepth 1 -type d ! -name "${zeroMqArch}" \
      -exec rm -rf {} +
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    find "$packageDir/node_modules/zeromq/build/linux/${zeroMqArch}/node" \
      -mindepth 1 -maxdepth 1 -type d -name 'musl-*' \
      -exec rm -rf {} +
  '';
```
