From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Wed, 12 Aug 2026 08:59:40 +0000
Message-ID: <551713.c5264598073@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5264598073
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nv2k After investigating for a while, I found the cause of the crash: `autoPatchelf` moves `PT_INTERP` beyond `detect-libc`’s 2 KiB scan range. Its `process.report` fallback then trips Electron’s CFI, causing a `SIGILL`.

So this crash is triggered by nix packaging and we can work around it by using the glibc watcher directly.
