From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Fri, 02 Oct 2026 09:17:05 +0000
Message-ID: <568883.c5948994103@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883#issuecomment-5948994103
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Checked head `af42fd2`:

- `util-linux.lib` is more targeted and `libuuid.so.1` is in the `lib` output — good call.
- Substring match is right; the title becomes `Zoom Workplace - <account>` after sign-in, so exact match would have broken.
- `stdenv.cc.cc.lib` trims the closure nicely, and the commits stay atomic.

One non-blocking nit: the third commit message lists only `libstdc++`, `libatomic`, `libgomp`, but gcc's `lib` output also carries `libgcc_s.so.1` (needed at runtime). Could mention it or drop the list.

CI is green; nothing else from me.

AI disclosure: this review was prepared with AI assistance (OpenCode / DeepSeek V4.1 Flash) and reviewed by me.
