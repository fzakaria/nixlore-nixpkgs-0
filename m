From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: fails when stopping services disconnects the fds
Date: Wed, 19 Nov 2025 16:03:51 +0000
Message-ID: <462179.c3553508318@nixpkgs.nixlore.dev>
In-Reply-To: <462179@nixpkgs.nixlore.dev>
References: <462179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462179#issuecomment-3553508318
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I want to go back again and play with `systemd-run` options. For example, right now we run `--collect` that ends up collecting the logs from `nixos-rebuild-switch-to-configuration.service` even if the service fails.

We could remove this flag if it is important for users to keep a log of the service activation if it fails (however I think we need to generate a dynamic service name in this case to avoid conflicts, maybe we could do `nixos-rebuild-switch-to-configuration-$timestamp.service` to make it easier to separate between each activation).
