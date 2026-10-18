From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.cqueues: install for the selected Lua interpreter
Date: Sun, 18 Oct 2026 02:39:55 +0000
Message-ID: <574857.c6244817857@nixpkgs.nixlore.dev>
In-Reply-To: <574857@nixpkgs.nixlore.dev>
References: <574857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574857#issuecomment-6244817857
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, some context I should have put in the description... I'm moving packages to Lua 5.5 (#570322), and #574651 does that for `luarocks` itself. Before I can switch `luarocks-nix`, I need packages like cqueues to keep working when they're regenerated on 5.5. Master isn't broken today.

Upstream publishes one rockspec per Lua version, as in past releases. The generator picks `.52-0` today and would pick `.55-0` after the switch. The rockspec's `install_target` decides which module gets installed, and only the 5.1 and 5.2 builds include the compat-5.3 shim. With `.55-0`, Lua 5.1, 5.2 and LuaJIT would build but fail at `require`. This PR makes the install target follow the interpreter.

For regress, `make check` exists, but it rebuilds for every Lua version and includes tests that look network-dependent. Could I take it as a follow-up? I'd like to try running the offline tests against the installed module in `passthru.tests`.
