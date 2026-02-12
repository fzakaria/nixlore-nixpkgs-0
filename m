From: "llehouerou" <llehouerou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waves: init at 0.1.41
Date: Thu, 12 Feb 2026 09:24:44 +0000
Message-ID: <489484.c3889721753@nixpkgs.nixlore.dev>
In-Reply-To: <489484@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484#issuecomment-3889721753
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough review and testing on all platforms!

I've pushed an update (0.1.39 -> 0.1.41) that addresses everything:

- **`versionCheckHook`** added as requested
- **Darwin tests disabled** (`doCheck = !stdenv.hostPlatform.isDarwin`) — the `modernc.org/libc` dependency (used by the pure-Go SQLite driver) panics when the macOS sandbox blocks access to `/etc/protocols`
- **aarch64-linux build fixed** — `syscall.Dup2` doesn't exist on arm64 Linux (the kernel only implements `dup3`), replaced with `golang.org/x/sys/unix.Dup2` which handles the fallback automatically
