From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.qemu-user
Date: Sun, 15 Mar 2026 10:41:26 +0000
Message-ID: <464805.c4062745352@nixpkgs.nixlore.dev>
In-Reply-To: <464805@nixpkgs.nixlore.dev>
References: <464805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464805#issuecomment-4062745352
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU's `configure` script detects if PIE should be enabled by test compiling a program. With `pkgsStatic`, on x86_64-linux, this compilation fails, and PIE is disabled. On aarch64-linux, this compilation succeeds, ~~generating a broken program. However, `configure` never actually checks if the program works, so it just keeps going assuming that PIE works.~~.... but somehow, only to a point? If I compile a small program it seems to work, but qemu doesn't end up working... why...
