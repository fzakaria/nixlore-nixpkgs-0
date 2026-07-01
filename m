From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 19:36:57 +0000
Message-ID: <537429.rc3508597099@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3507752470@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3507752470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3508597099
X-GitHub-Login: sepointon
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

Nifty, thanks! Less conditionals is more happy.
