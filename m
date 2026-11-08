From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.4 -> 1.1.5
Date: Sun, 08 Nov 2026 19:36:23 +0000
Message-ID: <575484.rc4507521345@nixpkgs.nixlore.dev>
In-Reply-To: <575484.rc4507363198@nixpkgs.nixlore.dev>
References: <575484@nixpkgs.nixlore.dev> <575484.rc4507363198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575484#discussion_r4507521345
X-GitHub-Login: matshch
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

I am not that versed in macOS sandbox profiles either, but my reading is as following:
- Allow an outbound network syscall when both of the following are true:
  - When the local side of the connection has an IP address.
  - When the remote side of the connection does not have an IP address.

That's a very limiting combination of conditions, as usually IP connections should have an IP address on both sides. Basically the only way to get through this rule is to use some XNU syscall that does not pass the remote IP address when checking sandbox rules. All the main syscalls (`connect`, `sendto`, `sendmsg`) always set IP addresses of both sides when checking sandbox rules, so the profile can filter on them. The only exception that I have found is the `sendfile` syscall, and it only works on connected sockets anyway, so we have already verified that this is a local connection (or else we wouldn't have a valid socket to use `sendfile` on).

You can look at it from another perspective: the only reason why `sendfile` was not allowed is because the kernel does not pass a remote IP address (you can check the link in the comment), so that is the only case we are allowing by this rule.
