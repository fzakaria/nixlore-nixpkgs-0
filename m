From: "kevinastone" <kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Mon, 16 Nov 2026 03:09:10 +0000
Message-ID: <588717.c6906185730@nixpkgs.nixlore.dev>
In-Reply-To: <588717@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#issuecomment-6906185730
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work locally?

It does for my platform (`aarch64-darwin`), but I see that it expects some basic coreutils that aren't available on linux at the root paths.

```
Found the cause of the x86_64-linux failures:

• src/plugins.rs (including Process::drop in production code!) and the failing tests in src/plugins.rs,
src/plugin_install.rs, and src/app/tests.rs hardcode /bin/kill, /bin/cat, /bin/echo, and /bin/sleep.
• Those paths exist in the macOS sandbox (aarch64-darwin), so it passed locally, whereas the Linux Nix
sandbox only provides /bin/sh.
```

I've patched these items as a workaround, though I'll see about what we can upstream here.
