From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: lint, format update script, switch to sri hashes
Date: Sun, 06 Dec 2026 10:27:25 +0000
Message-ID: <598229.rc4816319434@nixpkgs.nixlore.dev>
In-Reply-To: <598229.rc4815901638@nixpkgs.nixlore.dev>
References: <598229@nixpkgs.nixlore.dev> <598229.rc4815901638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598229#discussion_r4816319434
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
> @@ -84,11 +85,31 @@ def get_hash(kernel: KernelRelease):
>          .decode()
>          .strip()
>      )
> -    return f"sha256:{hash}"
> +
> +    sri_hash = (

Changed to nix store prefetch-file to get the sri hash directly.
