From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: 0.8.4 -> 0.8.5
Date: Sun, 18 Oct 2026 10:48:40 +0000
Message-ID: <535837.c6248930425@nixpkgs.nixlore.dev>
In-Reply-To: <535837@nixpkgs.nixlore.dev>
References: <535837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535837#issuecomment-6248930425
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should backport to `nixos-26.05` as kernel 6.17 enables `CONFIG_TRACEFS_AUTOMOUNT_DEPRECATED`: https://github.com/gregkh/linux/commit/9ba817fb7c6afd3c86a6d4c3b822924b87ef0348, and `nixos-26.05` using kernel 6.18 as the `pkgs.linux_default` in #485549, as a result without commit https://github.com/mchehab/rasdaemon/commit/649372a6f06be9c79277574cf9b6ac9939b82217 of https://github.com/mchehab/rasdaemon/pull/231 that appeared in `0.8.5`, `rasdaemon` would always fails to start and logging `Can't locate a mounted debugfs`: https://github.com/mchehab/rasdaemon/issues/227 due to `/sys/kernel/debug/tracing` is deprecated.
