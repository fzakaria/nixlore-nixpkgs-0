From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] app2unit: fix missing runtime dependency
Date: Sat, 24 Jan 2026 14:34:08 +0000
Message-ID: <483200.c3794752233@nixpkgs.nixlore.dev>
In-Reply-To: <483200@nixpkgs.nixlore.dev>
References: <483200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483200#issuecomment-3794752233
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is xdg terminal exec really a hard dependency here? The aur packages don't seem to list it.

The upstream [README.md](https://github.com/Vladimir-csp/app2unit/blob/83e2656fb8d39ad71e2f8a5ba113a9cedc90841f/README.md#terminal-support) says:
> ## Terminal support
> 
> Requires `xdg-terminal-exec`. When the terminal is requested explicitly (with `-T`
argument or `*-term` executable link), any unknown option starting with `-`
after `-T` and before `--` (or a command) are passed to `xdg-terminal-exec` to
be handled according to the
[Default Terminal Spec proposal](https://gitlab.freedesktop.org/terminal-wg/specifications/-/merge_requests/3).

Maybe `withTerminalSupport ? true` (or `false`) could be added as a package argument?
Because `xdg-terminal-exec` is only needed for starting terminal applications.
