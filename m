From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel-hub: update dataDir option default to match it's type
Date: Fri, 13 Nov 2026 13:19:59 +0000
Message-ID: <566908.c6854134657@nixpkgs.nixlore.dev>
In-Reply-To: <566908@nixpkgs.nixlore.dev>
References: <566908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566908#issuecomment-6854134657
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the beszel NixOS test against it and it actually breaks on current master. #542140 recently changed `toOption` in `systemd-lib` to interpolate paths (`"${x}"`), so with the path literal as the default, Nix tries to copy `/var/lib/beszel-hub` into the store during eval and fails with path `'/var/lib/beszel-hub' does not exist`. On a machine where the directory does exist, it would copy the whole state dir into the store, which is even worse.

The old default was fine. `types.path` accepts absolute paths as strings, so `"/var/lib/beszel-hub"` already matches the type. I think we can just leave it as it was.
