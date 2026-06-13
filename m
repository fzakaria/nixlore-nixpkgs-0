From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: ship empty /etc/machine-id placeholder on immutable /etc
Date: Sat, 13 Jun 2026 20:32:28 +0000
Message-ID: <529950.c4699710515@nixpkgs.nixlore.dev>
In-Reply-To: <529950@nixpkgs.nixlore.dev>
References: <529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529950#issuecomment-4699710515
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not catching this in the original PR. It's unfortunate that systemd does not consider symlinked /etc/machine-id to be supported.

> For users who need a persistent ID, there are two main options:
> 
> * bind-mount a writable backing file from initrd (and clear the commit condition)
> * pass `systemd.machine_id=` / `systemd.machine_id=firmware` on the kernel command line.

I think it would be useful to document this in the `etc-overlay` section of the nixos manual
