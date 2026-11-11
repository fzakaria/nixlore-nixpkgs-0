From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.4 -> 1.1.5
Date: Wed, 11 Nov 2026 13:04:39 +0000
Message-ID: <575484.rc4538212818@nixpkgs.nixlore.dev>
In-Reply-To: <575484.rc4507363198@nixpkgs.nixlore.dev>
References: <575484@nixpkgs.nixlore.dev> <575484.rc4507363198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575484#discussion_r4538212818
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
> @@ -26,14 +26,11 @@ buildGoModule (finalAttrs: {
> [...]
> -      ];
> -    in
> -    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +  # sendfile(2) in XNU kernel does not set remote address when checking syscall against sandbox rules
> +  # https://github.com/apple-oss-distributions/xnu/blob/f6217f891ac0bb64f3d375211650a4c1ff8ca1ea/bsd/kern/uipc_syscalls.c#L3790-L3791
> +  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    (allow network-outbound (require-all (local ip) (require-not (remote ip))))
> +  '';

One issue with sandbox profiles is that they won't work for sandbox=true (only for =relaxed). Maintaining the skip list is more universal for this reason.

Eventually, https://github.com/NixOS/nix/pull/16632 is merged and becomes ubiquitous and then the list can be revisited.
