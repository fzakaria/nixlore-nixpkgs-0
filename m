From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.rust-out-of-tree-module: 0-unstable-2024-05-06 -> 0-unstable-2025-03-10
Date: Mon, 10 Nov 2025 05:22:50 +0000
Message-ID: <460119.r3440877452@nixpkgs.nixlore.dev>
In-Reply-To: <460119@nixpkgs.nixlore.dev>
References: <460119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460119#pullrequestreview-3440877452
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The upstream package does not work on kernel versions prior to 6.15 as it uses the `authors` key in the `module` macro, which is only available in kernel version 6.15 and greater. [6.14 docs](https://rust.docs.kernel.org/6.14/macros/macro.module.html) and [6.15 docs](https://rust.docs.kernel.org/6.15/macros/macro.module.html).

There is also an error related to `__LOG_PREFIX`, but I have not been able to drill down into the changes to see which minimum kernel version the package works on.

I recommend modifying the `meta.broken` to:
`broken = kernel.kernelOlder "6.17" || !kernel.withRust;`

This should be fine as it is broken on version 6.12 and the next newest version `nixpkgs` builds is currently 6.17.
