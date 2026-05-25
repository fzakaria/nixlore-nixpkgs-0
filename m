From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: create uninitialized /etc/machine-id with readonly /etc/
Date: Mon, 25 May 2026 08:35:53 +0000
Message-ID: <523894.c4532834880@nixpkgs.nixlore.dev>
In-Reply-To: <523894@nixpkgs.nixlore.dev>
References: <523894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523894#issuecomment-4532834880
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, with this fix, systemd will generate a new transient `/etc/machine-id` on every boot, which in most cases will be different each time.

I think it would be preferable to symlink or bind-mount `/etc/machine-id` to a conventional mutable persistent location (maybe `/var/lib/nixos/machine-id`, like what we do for userborn), to preserve systemd first-boot semantics.

Ref: https://github.com/nix-community/preservation/pull/23/changes#diff-a7e9fed4bb5bc260fb810fc55ee5e78a8b5b0f153e8307b1b84f635fcd74598f
