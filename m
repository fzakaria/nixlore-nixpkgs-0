From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 25 Jul 2026 11:24:32 +0000
Message-ID: <545516.c5078306966@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#issuecomment-5078306966
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are unrelated:

# x86_64-linux
- avante-nvim and rocks-nvim: Both fail with `Invalid log level: 3`. Their logging in `lua/avante/utils/log.lua` and `lua/rocks/log.lua` add entries to a table while iterating over the same table
- fff-nvim: https://github.com/NixOS/nixpkgs/pull/545572
- vectorcode-nvim: Known flaky test
# aarch64-linux
- luajitPackages.neotest: `tests/unit/client/strategies/integrated_spec.lua` fails, but unrelated to this PR
- Other 4 failures are cascading dependencies of the above
