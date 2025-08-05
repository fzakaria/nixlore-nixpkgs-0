From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Tue, 05 Aug 2025 11:25:18 +0000
Message-ID: <429972.c3154804976@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3154804976
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled compression in kbd now to get rid of bash. Fonts and keymaps are now stored uncompressed by default.

From the 899eb19700d40c124e5f30475323de0091f20755:

> Increases the binary size by 2.3MiB. However, with the 9MiB saved
by removing the excessive dictionary from cracklib (https://github.com/NixOS/nixpkgs/pull/429797), this still
results in a net reduction of the mandatory closure size.
>
> Once kbd allows using the compression libraries instead of shelling out
to the binaries (github.com/https://github.com/legionus/kbd/issues/138) we can compress by
default again.
>
> Add the package `kbdCompressed` for users that want to load custom
compressed fonts and keymaps. Alternatively, they can still uncompress
custom fonts and keymaps themselves and then call loadkeys/setfont on
it.
