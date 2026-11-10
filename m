From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Tue, 10 Nov 2026 03:34:18 +0000
Message-ID: <565408.c6758220312@nixpkgs.nixlore.dev>
In-Reply-To: <565408@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#issuecomment-6758220312
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — and sorry for the duplicate work; closing #537630 is much appreciated.

I've rebased on master (9e4c9b6b) and dropped the `linux.nix` change, so the PR is now only `nixos/modules/misc/ids.nix` and `nixos/modules/programs/_1password-gui.nix`, and the commit message no longer claims a patchelf change. I re-checked the interpreter/RUNPATH point here as well: in a current build, `share/1password/1password-mcp` comes out with the Nix glibc interpreter, so #579025 does cover it. While rebasing I also dropped the explicit `permissions` on the wrapper — `security.wrappers` already defaults to `u+rx,g+x,o+x`, which gives the same mode as the sibling `1Password-BrowserSupport` entry.

One question about your nixosTest: did the client get past the relay and complete an actual `authenticate` / `list_environments` call, or only start the process? The effective-GID rejection happens at connection time, so starting the server doesn't exercise it. My original end-to-end run had a local workaround installed that provided the same `/run/wrappers/bin/1password-mcp` path, so I don't count it as proof for the module on its own. If your test did the handshake, that's the data point I'm missing.
