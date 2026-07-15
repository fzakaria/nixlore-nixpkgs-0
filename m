From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Wed, 15 Jul 2026 07:17:11 +0000
Message-ID: <541354.c4977903345@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#issuecomment-4977903345
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the build-graph we have nodes with different systems, so they get scheduled to different builders.

I see no evidence in https://github.com/NixOS/infra/tree/main/builders that we configure our hydra build machines with remote builders. It's possible I'm missing it, here's one thing I checked:

```console
$ nix repl github:NixOS/infra
...
nix-repl> nixosConfigurations.elated-minsky.config.nix.distributedBuilds
false

nix-repl> nixosConfigurations.elated-minsky.config.nix.buildMachines
[ ]
```
