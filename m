From: "fabianbuettner" <fabianbuettner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: aarch64 build (GCC 15) segfaults in bundled SQLite (unixShmLock / WAL)
Date: Fri, 05 Jun 2026 17:20:05 +0000
Message-ID: <526286.c4633853175@nixpkgs.nixlore.dev>
In-Reply-To: <526286@nixpkgs.nixlore.dev>
References: <526286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526286#issuecomment-4633853175
X-GitHub-Login: fabianbuettner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a bugreport in binutils/ld as it seems like the --fix-cortex-a53-843419 errata workaround seems to be [incomplete](https://sourceware.org/bugzilla/show_bug.cgi?id=34200).
Note that the AArch64 builds in the binary cache have this workaround not enabled for some reason.
After enabling the flag, that is supposed to enable the fix in the linker, the binary crashes in a different location due to a shift in the layout.
