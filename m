From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.51.2 -> 3.59.0
Date: Fri, 08 May 2026 22:05:33 +0000
Message-ID: <517427.c4410180980@nixpkgs.nixlore.dev>
In-Reply-To: <517427@nixpkgs.nixlore.dev>
References: <517427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517427#issuecomment-4410180980
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error was was apparently introduced with commit [9566e317](https://gitlab.exherbo.org/sydbox/sydbox/-/commit/9566e317b1970052c874b73c59a0a044cd0158b7).

The `st_nlink` field of `struct stat64` is of type `nlink_t`, which happens to be `u64` on x86-64, but `u32` on aarch64.

If this is just an issue with the test, we could skip that specific one for affected platforms until fixed upstream.
