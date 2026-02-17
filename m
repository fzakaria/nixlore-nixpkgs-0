From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Tue, 17 Feb 2026 13:53:51 +0000
Message-ID: <485285.c3914826177@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#issuecomment-3914826177
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was suggested in [#445176 (comment)](https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2406879765) by @dotlambda.

Oh good memory, I had forgotten 😅.

> Personally I always use the /var/lib/<module> directory for storing data, but I can imagine that someone wants to store it in another place (in that case they may just mount a partition to the whole /var/lib). Most modules don't expose this option, and users have to set systemd.services.n8n.serviceConfig.StateDirectory = lib.mkForce "/path/to/module/dir".

Mmmh, after making the changes, I think it didn't make much sense to me anymore. It complicates things. I'm more of the opinion to keep it as it is until someone requests it.
I did keep my change to `StateDirectory = baseNameOf cfg.environment.N8N_USER_FOLDER`. Let me know if you don't think I should.

I separated my changes into several commits.
