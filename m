From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 11:05:33 +0000
Message-ID: <449945.c3401263658@nixpkgs.nixlore.dev>
In-Reply-To: <449945@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#issuecomment-3401263658
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally fileSystems."/".autoResize and boot.growPartition should be enabled as well, otherwise the booted system will simply run with the original size of the backing disk.

That's a different layer IMO. This one affects the virtual disk for the VM. How it's used by the nixos closure inside that is a different question, even though both are coming from the same evaluation.

the nixos closure could e.g. put a separate partition on the extra space, or use systemd-repart, etc.
