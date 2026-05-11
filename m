From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.prowlarr doesn't use dataDir option
Date: Mon, 11 May 2026 04:57:37 +0000
Message-ID: <445983.c4417710914@nixpkgs.nixlore.dev>
In-Reply-To: <445983@nixpkgs.nixlore.dev>
References: <445983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445983#issuecomment-4417710914
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as not-a-bug, see #446122 for the analysis with a reproduced test log.

`cfg.dataDir` is already bind mounted onto `/var/lib/private/prowlarr` (the on-disk `StateDirectory`). Inside the service's namespace that path is exposed as `/var/lib/prowlarr`, so the hardcoded path in `ExecStart` is correct. Verified by the `customDataDir` subtest in `nixos/tests/prowlarr.nix`.

(Re the symlink question above: systemd automatically sets `StateDirectorySymlink=` whenever `DynamicUser=` and `StateDirectory=` are combined, so the symlink does get created.)
