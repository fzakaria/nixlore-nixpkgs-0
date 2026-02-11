From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Wed, 11 Feb 2026 08:26:43 +0000
Message-ID: <485821.c3882999299@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#issuecomment-3882999299
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's going on in more detail:

Errors look like:

```
ERROR: noBrokenSymlinks: the symlink /nix/store/zrxs9yys7a1dlpgcmj1zpvh57j7g69y3-libselinux-aarch64-unknown-linux-gnu-3.10-py/lib/python3.13/site-packages/_selinux.cpython-313-x86_64-linux-gnu.so points to a missing target: /nix/store/zrxs9yys7a1dlpgcmj1zpvh57j7g69y3-libselinux-aarch64-unknown-linux->                        
```

preFixup:

```
$ ls -al $py/${python3.sitePackages}/selinux  
total 293
drwxr-xr-x 2 nixbld nixbld      5 Feb 11 08:16 .
drwxr-xr-x 3 nixbld nixbld      4 Feb 11 08:16 ..
-rw-r--r-- 1 nixbld nixbld  39389 Feb 11 08:16 __init__.py
-rwxr-xr-x 1 nixbld nixbld 394160 Feb 11 08:16 _selinux.cpython-313-aarch64-linux-gnu.so
-rwxr-xr-x 1 nixbld nixbld 370016 Feb 11 08:16 audit2why.cpython-313-aarch64-linux-gnu.so
total 52

$ ls -al $py/${python3.sitePackages}
total 52
drwxr-xr-x 3 nixbld nixbld  4 Feb 11 08:21 .
drwxr-xr-x 3 nixbld nixbld  3 Feb 11 08:21 ..
lrwxrwxrwx 1 nixbld nixbld 48 Feb 11 08:21 _selinux.cpython-313-x86_64-linux-gnu.so -> selinux/_selinux.cpython-313-x86_64-linux-gnu.so
drwxr-xr-x 2 nixbld nixbld  5 Feb 11 08:21 selinux
```

I guess I can delete and recreate the symlink in preFixup rather than that nastiness
