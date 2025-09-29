From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 29 Sep 2025 13:24:35 +0000
Message-ID: <447173.c3346937447@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-3346937447
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file name is only used as a last resort to sort entries after looking at `sort-key`, `version` (which contains the nixos generation number), and `machine-id` (see https://uapi-group.org/specifications/specs/boot_loader_specification/#sorting).
So in practice for us, this means that we sort first by `sort-key`, and then by the generation number.

For the boot default, we don't rely on changing the `sort-key` of the entry (which is surprising, and also annoying when we use content hashing since the content changes based on whether the entry is set as default or not), and instead we set the default ~~using EFI vars~~ in `loader.conf`.
