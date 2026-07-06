From: "Linschlager" <Linschlager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/azure-image: disk images apparently corrupted by additionalSpace
Date: Mon, 06 Jul 2026 09:32:56 +0000
Message-ID: <516860.c4891247782@nixpkgs.nixlore.dev>
In-Reply-To: <516860@nixpkgs.nixlore.dev>
References: <516860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516860#issuecomment-4891247782
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. My working theory is that `truncate` does not correctly preserve the "footer" which azure requires to be the last 512B in the vhd file.
Unfortunately, I'm not sufficiently versed in linux disk tooling to suggest a good solution.

However, I have found a workaround for myself by building the image at a fixed disk size of 32GB (`virtualisation.diskSize = 32000;`) and expanding it in azure after the fact (`--size-gb` when taking a snapshot of the virtual disk)
