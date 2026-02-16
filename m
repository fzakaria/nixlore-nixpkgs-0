From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add update.sh script
Date: Mon, 16 Feb 2026 15:28:08 +0000
Message-ID: <491061.c3909086942@nixpkgs.nixlore.dev>
In-Reply-To: <491061@nixpkgs.nixlore.dev>
References: <491061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491061#issuecomment-3909086942
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node_module hash is currently platform-dependent because it was easier to implement than investigating the underlying differences. If the hash can be made platform-independent, we should merge it into a single value. This allows the standard `nix-update-script` workflow to work properly:

```
nix-shell maintainers/scripts/update.nix --argstr package opencode --argstr commit true
```

This command also automatically generates the commit message.
