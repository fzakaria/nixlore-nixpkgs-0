From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Fri, 13 Nov 2026 10:22:57 +0000
Message-ID: <587532.rc4562147068@nixpkgs.nixlore.dev>
In-Reply-To: <587532.patch.5d946d83518f@nixpkgs.nixlore.dev>
References: <587532@nixpkgs.nixlore.dev> <587532.patch.5d946d83518f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532#discussion_r4562147068
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -50,7 +68,7 @@ let
>            --frozen-lockfile \
>            --ignore-scripts \
>            --no-progress \
> -          --os="*"
> +          --os=${installOs}

Nonblocking nitpick: `--os=${installOs}` is unquoted. Use `--os="${installOs}"` so the shell does not expand `*` into filenames.
