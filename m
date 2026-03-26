From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:31:37 +0000
Message-ID: <503032.r4012827374@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#pullrequestreview-4012827374
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Main issue is that this now broke because s-t-c is outputting logs on stdout, while nixos-rebuild is supposed to only return the new store path on stdout, so this breaks for instance the nixos-upgrade service in nixpkgs (and likely other tools).

I think s-t-c should just never write to stdout.

I included some other small improvements and suggestions as well.
