From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-migrate: fix startup panic, set version
Date: Thu, 12 Nov 2026 03:16:08 +0000
Message-ID: <584660.c6813318042@nixpkgs.nixlore.dev>
In-Reply-To: <584660@nixpkgs.nixlore.dev>
References: <584660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584660#issuecomment-6813318042
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is active (v4.20.1 was released in September), but their `Makefile` doesn't build with `snowflake`. Nixpkgs added it to `tags` in a 2024 PR, and `gosnowflake` is the only driver that panics on Go 1.23.

Instead of carrying a `godebug` workaround, I just dropped `snowflake` from `tags`. That matches upstream's release build, keeps the derivation patch-free, and fixes the panic cleanly.
