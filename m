From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Fri, 18 Jul 2025 17:54:45 +0000
Message-ID: <426407.c3090237552@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3090237552
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the failure.
`sudo nom-build -A renovate --option build-dir /nix/var/nix/builds` builds successfully for me, but if I run the build on a tmpfs filesystem with `sudo nom-build -A renovate --option build-dir /tmp/nix-build-test`, the build fails.
I'm not sure if this is the fault of pnpm or nix.
I also tried building on `/dev/shm` since it's also a tmpfs, and that also fails.
