From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Mon, 22 Sep 2025 13:35:56 +0000
Message-ID: <440224.rc2368438063@nixpkgs.nixlore.dev>
In-Reply-To: <440224@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#discussion_r2368438063
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -503,6 +504,10 @@ rec {
>        substituteInPlace src/client/fuse_ll.cc \
>          --replace-fail "mount -i -o remount" "${util-linux}/bin/mount -i -o remount"
>  
> +      substituteInPlace src/{ceph-osd-prestart.sh,ceph-post-file.in,init-ceph.in} \

@josh Compared to the current state, where `getopt` is on PATH for all Ceph services, this approach runs the risk of missing programs that use it and getting outdated.

I think if we want to go this way (which has the benefit that Ceph binaries also work standalone, when not running under NixOS systemd services), we should at least have a `grep` for exhaustiveness in the source repo.

For example:

```
$ git grep GETOPT=

src/ceph-osd-prestart.sh:  GETOPT=/usr/local/bin/getopt
src/ceph-osd-prestart.sh:  GETOPT=getopt
src/ceph-post-file.in:  GETOPT=/usr/local/bin/getopt
src/ceph-post-file.in:  GETOPT=getopt
src/init-ceph.in:  GETOPT=/usr/local/bin/getopt
src/init-ceph.in:  GETOPT=getopt
src/script/run-make.sh:        GETOPT=/usr/local/bin/getopt
src/script/run-make.sh:        GETOPT=getopt
src/script/run_tox.sh:    GETOPT=/usr/local/bin/getopt
src/script/run_tox.sh:    GETOPT=getopt
src/tools/ceph-monstore-update-crush.sh:    GETOPT=/usr/local/bin/getopt
src/tools/ceph-monstore-update-crush.sh:    GETOPT=getopt
src/tools/setup-virtualenv.sh:    GETOPT="/usr/local/bin/getopt"
src/tools/setup-virtualenv.sh:    GETOPT=getopt
```

finds a couple more files (unclear so far if relevant).
