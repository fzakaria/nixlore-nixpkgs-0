From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Sun, 07 Dec 2025 22:37:27 +0000
Message-ID: <468244.c3623643970@nixpkgs.nixlore.dev>
In-Reply-To: <468244@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#issuecomment-3623643970
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixosTests on aarch64-linux seem to be broken.

I am unable to reproduce this on `aarch64-linux`. The tests pass for me on `x86_64-linux` and `aarch64-linux` without issues.

> But also on the previous Hydro builds..

Could you share a link to one that failed, please? Because https://hydra.nixos.org/job/nixos/unstable/nixpkgs.forgejo-runner.aarch64-linux and https://hydra.nixos.org/job/nixos/unstable/nixos.tests.forgejo.sqlite3.aarch64-linux look just fine. Not sure what you mean.

> I don't think forgejo-runner supports aarch64 based on [code.forgejo.org/forgejo/runner#architectures-os](https://code.forgejo.org/forgejo/runner#architectures-os) and that there's no aarch64 binaries on the release page.

https://code.forgejo.org/forgejo/runner#architectures-os literally states:

> The Forgejo runner is supported and tested on `amd64` and `arm64` ([binaries](https://code.forgejo.org/forgejo/runner/releases) and [containers](https://code.forgejo.org/forgejo/-/packages/container/runner/versions)) on Operating Systems based on the Linux kernel.

Their `arm64` is our `aarch64-linux`. They just opted to use `arm64`, likely because that's the wording that Docker uses.
Similarly, there are both `amd64` and `arm64` binaries attached to each release.
