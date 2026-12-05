From: "ichabot" <ichabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: reload instead of restart when .netdev files change (systemd >= 257)
Date: Sat, 05 Dec 2026 14:11:46 +0000
Message-ID: <574094.c7439369120@nixpkgs.nixlore.dev>
In-Reply-To: <574094@nixpkgs.nixlore.dev>
References: <574094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574094#issuecomment-7439369120
X-GitHub-Login: ichabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, #595739 is exactly what I had in mind, so no separate PR from my side. I have been running the same mechanism (.netdev files as reload triggers, systemd >= 257) through a local override since October, with WireGuard: after editing one tunnel's .netdev, networkd is not restarted and the other WireGuard links keep their sessions. The edited netdev gets its peer list replaced, so a removed peer is really gone.

For the immutable settings, please keep #595781; it describes that problem more precisely than this issue. I will close this one once the PR is merged (feel free to add "Closes #574094" to it).
