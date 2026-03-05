From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Thu, 05 Mar 2026 12:42:52 +0000
Message-ID: <496822.c4004793661@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4004793661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might.

- Enable [environment.enableDebugInfo](https://search.nixos.org/options?channel=unstable&query=environment.enableDebugInfo)
- Ensure you have `gdb` installed (e.g. `nix-shell -p gdb` as root)
- Run `coredumpctl debug <pid>` for the relevant process that crashed and left the core dump

That brings you into a gdb shell. From there run
- threads apply all bt full
- Press `c` to let it finish printing

Then dump the full gdb session into a codeblock here on the issue.
