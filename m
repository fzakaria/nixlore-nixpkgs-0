From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: add python3 to PATH for agent integration hooks
Date: Wed, 09 Dec 2026 16:32:49 +0000
Message-ID: <599873.r6264736981@nixpkgs.nixlore.dev>
In-Reply-To: <599873@nixpkgs.nixlore.dev>
References: <599873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599873#pullrequestreview-6264736981
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this looks good to me. I built it on x86_64-linux and started a server with only bash and coreutils on PATH; a new pane resolves `python3` to the wrapped store path and the hook imports work. `withPython = false` evaluates to the same derivation as master, so the opt-out is free.

I agree with wrapping over substituting a store path, for the reason you give: the hooks get copied into `$HOME` and would dangle after an update and GC.

Three small things inline, none blocking. It might also be worth a line in the description that a running herdr server has to be restarted to pick up the new PATH.

Assisted-by: Claude Code (Claude Fable 5.2)

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
