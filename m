From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: disable version management before any execution of pnpm commands
Date: Tue, 24 Mar 2026 19:47:50 +0000
Message-ID: <503118.c4120929537@nixpkgs.nixlore.dev>
In-Reply-To: <503118@nixpkgs.nixlore.dev>
References: <503118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503118#issuecomment-4120929537
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show a hanging example?

https://hydra.nixos.org/build/324746143
```
Executing pnpmConfigHook
 ERROR  Command failed with exit code 1: pnpm add pnpm@10.28.1 --loglevel=error --allow-build=@pnpm/exe --no-dangerously-allow-all-builds --config.node-linker=hoisted --config.bin=bin
For help, run: pnpm help
Found 'pnpm' with version ' ERR_PNPM_META_FETCH_FAIL  GET https://registry.npmjs.org/pnpm: request to https://registry.npmjs.org/pnpm failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org

This error happened while installing a direct dependency of /build/.home/.local/share/pnpm/.tools/pnpm/10.28.1_tmp_54'
Using fetcherVersion: 2
Configuring pnpm store
```

https://github.com/NixOS/nixpkgs/blob/e39a7aa965a73fbc0c578f28416e33182ab3db3b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh#L20
