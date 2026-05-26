From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 06:47:56 +0000
Message-ID: <517991.c4541296553@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4541296553
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would still really prefer the systemd credentials concept. For one thing, the current version of this PR is duplicating a lot of code so that it can have similar unit ordering to the `zfs-import-${poo}.service` unit and come before corresponding mount units. It also uses assertions to guard that `load-key` only gets done by one service or the other, not both. I think these are just ownership problems; the zfs module is the one that owns the `load-key` operation, so it's best just to provide the key when *it* wants it. That's why the credential mechanism would be very nice; a credential can be provided by a socket activated service, and that means the service doesn't have to know anything about `load-key` or when to do it, and the ZFS module doesn't have to know anything about the provider.

That said, that's just my opinion. I don't think there's any other blockers. It would be ok to merge this as-is.
