From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Sat, 07 Mar 2026 20:20:07 +0000
Message-ID: <494001.c4017270196@nixpkgs.nixlore.dev>
In-Reply-To: <494001@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#issuecomment-4017270196
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, do you have a source with for this?
> 
> > `systemd-fstab-generator` canonicalizes `/bin` -> `/usr/bin`

@dramforever, I have explained the situation in more detail in the PR description, and also updated the commit description and inline documentation. But to summarize canonicalization happens because:
- `/bin` becomes a symlink to `/usr/bin` (I don't have a concrete explanation for this, just empirical evidence)
- `systemd-fstab-generator` canonicalizes the symlink, as documented in https://man.archlinux.org/man/systemd-fstab-generator.8.en
