From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Sat, 19 Jul 2025 09:28:06 +0000
Message-ID: <426407.c3092208349@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3092208349
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was not properly updated in https://github.com/NixOS/nixpkgs/commit/a8c9a2aa3e2a3fe0762b4b08b12b0f398b2d57b5

That looks fine, I'm pretty sure the same problem would've occurred before that PR, `fetcherVersion = 1` produces the same hash as before (including the PNPM bug that changes hashes on different machines). As previously mentioned `fetcherVersion = 2` produces a more stable hash

I tried building this multiple times (with `--rebuild renovate.pnpmDeps` and `--rebuild renovate`) both on this commit and after rebasing to master, all of the attempts worked

>  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.

That's weird... can you try again? I only got it when using `pnpm deploy` [bug](https://github.com/pnpm/pnpm/issues/5315) with `pnpm_9` or newer, I'm not sure what could cause it :/

> but if I run the build on a tmpfs filesystem with sudo nom-build -A renovate --option build-dir /tmp/nix-build-test

That builds for me and so do these:
- `sudo nom-build -A renovate.pnpmDeps --check --option build-dir /tmp/nix-build-test`
- `sudo nom-build -A renovate --check --option build-dir /tmp/nix-build-test`

Edit: on a VM I also got `ERR_PNPM_NO_OFFLINE_TARBALL`
