From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 16:59:40 +0000
Message-ID: <537429.rc3507752470@nixpkgs.nixlore.dev>
In-Reply-To: <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507752470
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -944,6 +945,9 @@ rec {
>              kernels.darwin
>            else if hasBsdPrefix args.kernel then
>              kernels.netbsd
> +          else if args.kernel == "wasi" then
> +            # For historical reasons, bare 'wasi' (i.e., without a revision number) corresponds to wasip1.
> +            kernels.wasip1

`getKernel` will already handle this, since you added an alias for `wasi` there. (I don’t know whether it makes sense to express the WASIp1 vs. WASIp2 difference as an “ABI” suffix – probably not?)
