From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:28:58 +0000
Message-ID: <537167.rc3501651045@nixpkgs.nixlore.dev>
In-Reply-To: <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.patch.b484df87605e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501651045
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
>  from typing import Final
>  
>  logger: Final = logging.getLogger(__name__)
>  
> +# The Linux kernel hardcodes a limit of 108 bytes for Unix sockets [0],
> +# but that includes one NULL byte at the very end, so the logical max
> +# length is 107 bytes.
> +# [0]: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/include/uapi/linux/un.h#n7

If we are going to link code in comments, please use stable links (e.g., specific commits or at least a specific kernel release).
