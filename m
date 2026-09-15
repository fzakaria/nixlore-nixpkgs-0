From: "zacharygoulet" <zacharygoulet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Tue, 15 Sep 2026 23:57:58 +0000
Message-ID: <553112.c5689820629@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5689820629
X-GitHub-Login: zacharygoulet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I got a regression on one of my builds and an ai agent identified the root cause as this PR. I'm not knowledgeable enough yet with nix to confirm that was the problem 100%, but hopefully, one of you guys who worked on it is.

I looked at the comment history and wasn't sure if that had been caught or not yet so I'm posting in case it hasn't.

Here is the diagnostic from the AI agent:

This PR looks like it introduced a regression in llvmPackages_21.clang-tools: switching from `substituteAll` to `substitute` in ba750cba7ae2 dropped a shebang-patching side effect that `substituteAll` apparently does automatically. The built bin/clang-tidy wrapper now ships with a literal #!/bin/sh instead of an absolute path into bash:

before: #!/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh
after:  #!/bin/sh

The wrapper's buildcpath()/buildcpluspath() use (( $# )), which needs bash. In the Nix build sandbox /bin/sh isn't bash, so those functions silently no-op and clang-tidy loses every -isystem/-idirafter include path (deps + the compiler's own bundled headers) — pretty much every TU fails on missing standard headers.
