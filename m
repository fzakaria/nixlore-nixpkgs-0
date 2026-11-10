From: "archfill" <archfill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Tue, 10 Nov 2026 03:59:42 +0000
Message-ID: <565408.c6758589383@nixpkgs.nixlore.dev>
In-Reply-To: <565408@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#issuecomment-6758589383
X-GitHub-Login: archfill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the careful question, and sorry for the unclear wording in my earlier comment. You're right: my nixosTest only checked that the server starts, so it didn't exercise the peer GID check.

I've since tried it end-to-end on my NixOS machine (nixpkgs `f4a03c0`, which includes #579025; 1Password 8.12.44), using a config that I believe is equivalent to this PR's module: group `onepassword-mcp` with GID 31003, plus a setgid `security.wrappers."1password-mcp"` pointing at `${pkgs._1password-gui}/share/1password/1password-mcp`, with default permissions (mode `2511`).

- `authenticate` succeeded
- `list_environments` returned successfully
- I saw no `Rejecting MCP connection` entries in the 1Password log

In case it's useful: my previous workaround used the same GID, 31003, but a group named `1password-mcp` and a separately patched copy of the binary. It was rejected with `Linux peer effective GID check failed`. I'm not certain which difference caused that, but it seems the `onepassword-mcp` group name used here may matter.

I hope this helps. Please let me know if there's anything else I can test.
