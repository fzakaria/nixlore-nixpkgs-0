From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Wed, 18 Mar 2026 17:38:06 +0000
Message-ID: <501061.c4084387608@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#issuecomment-4084387608
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever Yeah, the actual failure is qemu-user not implementing `io_setup` (returns ENOSYS). On native RISC-V hardware with AIO in the kernel, afalg _should_ work fine.

The existing `isAarch64` condition has the same root cause (#27979). A better fix would be to disable afalgeng whenever tests run under qemu-user, but I don't think we can express that today?

Fine to close this if people would rather not extend the arch list.
