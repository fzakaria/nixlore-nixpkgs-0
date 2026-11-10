From: "archfill" <archfill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Tue, 10 Nov 2026 02:47:48 +0000
Message-ID: <565408.c6757542147@nixpkgs.nixlore.dev>
In-Reply-To: <565408@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#issuecomment-6757542147
X-GitHub-Login: archfill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I had opened #537630 for the same integration, so I'll close mine in favor of this one to avoid duplicate review work.

FYI, the blocking review comment about the missing interpreter/RPATH should now be resolved on `master`: the package switched to `autoPatchelfHook` in #579025, and the bundled `1password-mcp` gets the Nix interpreter and RUNPATH without extra `patchelf` calls. I checked this with 8.12.44 and 8.12.46-26.BETA. So dropping the `linux.nix` change and rebasing should be enough to resolve the conflict.

With only the module changes on top of current `master`, I ran an ad hoc `nixosTest` for both stable and beta: GID 31003, `root:onepassword-mcp` with setgid, and a regular user can start the server through the wrapper.
