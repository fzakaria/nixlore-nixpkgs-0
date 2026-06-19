From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Fri, 19 Jun 2026 17:06:08 +0000
Message-ID: <533325.rc3443776811@nixpkgs.nixlore.dev>
In-Reply-To: <533325.rc3443641287@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev> <533325.rc3443641287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#discussion_r3443776811
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfsdump/package.nix b/pkgs/by-name/xf/xfsdump/package.nix
> @@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>      libxfs
>      ncurses
>    ];
> +  # xfsdump doesn't use flexible array. The old dh_name[6] causes buffer
> +  # overflow crash while strcpy() in various places.
> +  hardeningDisable = [ "fortify" ];

No, still fails

```
#0  0x0000707b24ed6dcc in __pthread_kill_implementation () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#1  0x0000707b24e7965e in raise () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#2  0x0000707b24e60350 in abort () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#3  0x0000707b24e613c8 in __libc_message_impl.cold () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#4  0x0000707b24f68b79 in __fortify_fail () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#5  0x0000707b24f68444 in __chk_fail () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#6  0x0000707b24f6a193 in __strcpy_chk () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#7  0x00005fd35e7357a5 in dump_dirent.isra ()
#8  0x00005fd35e73b835 in content_stream_dump ()
#9  0x00005fd35e727611 in childmain ()
#10 0x00005fd35e718653 in cldmgr_entry ()
#11 0x0000707b24ed4d53 in start_thread () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#12 0x0000707b24f5c63c in __clone3 () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
```
