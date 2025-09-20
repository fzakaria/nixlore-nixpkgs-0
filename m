From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: unmute ldconfig
Date: Sat, 20 Sep 2025 06:34:52 +0000
Message-ID: <442783.c3314634709@nixpkgs.nixlore.dev>
In-Reply-To: <442783@nixpkgs.nixlore.dev>
References: <442783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442783#issuecomment-3314634709
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the actual problem was missing IA32 emulation support i would say its more of a problem of system architecture detection as steam (what `steam-run*` is primarily used for) is a 32bit application. If the bug that introduced the warning spew was fixed dropping the workaround is fine imo, if not we should probably parse `/proc/cmdline` if its a multi-arch fhsenv and emit an error if IA32 is disabled (which would still fails if its disabled in kernel build options, but the only other place to check is the kernel log which might require root permissions to check) or filter the warnings out as superfluous warnings are also really bad for debugging.
