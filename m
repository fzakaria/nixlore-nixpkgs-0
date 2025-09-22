From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Mon, 22 Sep 2025 17:52:38 +0000
Message-ID: <440224.rc2369638225@nixpkgs.nixlore.dev>
In-Reply-To: <440224.rc2368438063@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev> <440224.rc2368438063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#discussion_r2369638225
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -503,6 +504,10 @@ rec {
>        substituteInPlace src/client/fuse_ll.cc \
>          --replace-fail "mount -i -o remount" "${util-linux}/bin/mount -i -o remount"
>  
> +      substituteInPlace src/{ceph-osd-prestart.sh,ceph-post-file.in,init-ceph.in} \

The other scripts were only used at build time and don't exist in the final output. Maybe adding a grep assertion on `$out` that there are no missed `GETOPT=getopt` be good? Or should we just patch src more aggressively even for build time scripts?
