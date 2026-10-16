From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: fix check with restricted listxattr
Date: Fri, 16 Oct 2026 12:03:24 +0000
Message-ID: <573977.c6215079837@nixpkgs.nixlore.dev>
In-Reply-To: <573977@nixpkgs.nixlore.dev>
References: <573977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573977#issuecomment-6215079837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
composefs> stdout:
  composefs> Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=y
  composefs> Generating root dir
  composefs> Using seed 'b1b40090450689dd1f5789526d5d8aca'
  composefs> stderr:
  composefs> Traceback (most recent call last):
  composefs>   File "/build/source/tests/dumpdir", line 25, in list_xattrs
  composefs>     return sorted(os.listxattr(file, follow_symlinks=False))
  composefs>                   ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  composefs> OSError: [Errno 95] Operation not supported: '/build/lcfs-test.Cl7BXG/root'
  composefs> 
  composefs> During handling of the above exception, another exception occurred:
  composefs> 
  composefs> Traceback (most recent call last):
  composefs>   File "/build/source/tests/dumpdir", line 99, in <module>
  composefs>     dumpdir(args.path)
  composefs>     ~~~~~~~^^^^^^^^^^^
  composefs>   File "/build/source/tests/dumpdir", line 83, in dumpdir
  composefs>     dumpfile(root, root)
  composefs>     ~~~~~~~~^^^^^^^^^^^^
  composefs>   File "/build/source/tests/dumpdir", line 65, in dumpfile
  composefs>     for attr in list_xattrs(file):
  composefs>                 ~~~~~~~~~~~^^^^^^
  composefs>   File "/build/source/tests/dumpdir", line 28, in list_xattrs
  composefs>     if e.errno not in (errno.EPERM, errno.ENOTSUP):
  composefs>                        ^^^^^
  composefs> NameError: name 'errno' is not defined. Did you forget to import 'errno'?
  composefs> 
  composefs> 
  copying path '/nix/store/xqmk113zpxmz6s17f8s51laps149rf4q-auditable-cargo-1.98.1' from 'https://cache.nixos.org/'...
  composefs> 6/6 composefs:check-checksums            OK              6.77s
  composefs> 
  composefs> Summary of Failures:
  composefs> 
  composefs> 5/6 composefs:check-random-fuse   FAIL            2.66s   exit status 1
  composefs> 
  composefs> Ok:                5
  composefs> Fail:              1
  composefs> 
  composefs> Full log written to /build/source/build/meson-logs/testlog.txt
  error: Cannot build '/nix/store/40m9dflvrz0w44rj91hlgns7cn1csmab-composefs-1.0.8.drv'.
```
