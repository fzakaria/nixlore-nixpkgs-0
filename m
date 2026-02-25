From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Feb 2026 09:03:07 +0000
Message-ID: <446307.c3957802213@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3957802213
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you are setting the path to `csec-creds` by the second `csec-creds`. Is the second `csec-creds` a placeholder for the actual path? If yes, why can't you use the actual path?

Nope, it's actually the name for the system-level systemd credential, which is set up by sops. It's hard to expose that path, because only root can read it, while crowdsec can't. Also, all of this runs in a NixOS native container (i.e. systemd-spawn). Here's the whole file: https://github.com/rharish101/nix-configs/blob/main/modules/containers/authelia.nix
