From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs
Date: Tue, 10 Mar 2026 16:05:55 +0000
Message-ID: <451196.c4032644037@nixpkgs.nixlore.dev>
In-Reply-To: <451196@nixpkgs.nixlore.dev>
References: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196#issuecomment-4032644037
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(posting here in case someone else runs into issue)

I know this is an older issue but I ran into this as well when rebuilding my darwin system:

```shell
# sudo darwin-rebuild switch --flake ~/.config/nix --show-trace
...
error: derivation '/nix/store/7ihkwpcdsk41sk0sk3fiy88xcpjm59yx-nodejs-slim-22.22.1.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```

Like your system, mine also had `sandbox = true` set.

```shell
# nix config show | grep sandbox
...
sandbox = true
...
```

I set `nix.settings.sandbox` value to `false` and then rebuilt system using `NIX_CONFIG="sandbox = false" sudo darwin-rebuild switch --flake ~/.config/nix --show-trace`

System now able to build `nodejs-slim` from source. It's not ideal and should be pulling nodejs-slim from cache.nixos.org, but hydra reports build failure due to out of space error:

```
# nixpkgs:unstable:nodejs-slim_22.aarch64-darwin (https://hydra.nixos.org/job/nixpkgs/unstable/nodejs-slim_22.aarch64-darwin / https://hydra.nixos.org/build/323732403)
...
installing /nix/store/0hwvnfndqy5jzdy05hq3rzwvbs9yask2-nodejs-slim-22.22.1/include/node/cppgc/internal/finalizer-trait.h
installing /nix/store/0hwvnfndqy5jzdy05hq3rzwvbs9yask2-nodejs-slim-22.22.1/include/node/cppgc/internal/caged-heap-local-data.h
installing /nix/store/0hwvnfndqy5jzdy05hq3rzwvbs9yask2-nodejs-slim-22.22.1/include/node/cppgc/internal/base-page-handle.h
installing /nix/store/0hwvnfndqy5jzdy05hq3rzwvbs9yask2-nodejs-slim-22.22.1/include/node/cppgc/internal/caged-heap.h
/nix/var/nix/builds/nix-98764-1565301013/node-v22.22.1/out/Release/obj /nix/var/nix/builds/nix-98764-1565301013/node-v22.22.1
LLVM ERROR: IO failure on output stream: No space left on device
```
