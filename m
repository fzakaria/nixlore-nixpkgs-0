From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 14:20:24 +0000
Message-ID: <494583.c3973209388@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3973209388
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been working on the same upgrade based on the work from nh2's branch. I got ceph-single-node and ceph-single-node-bluestore passing cleanly with no mgr module import errors, using a direct backport of upstream [ceph/ceph#66794](https://redirect.github.com/ceph/ceph/pull/66794). Here's my work on this: https://github.com/James-1701/nixpkgs/tree/ceph-20.

This PR uses the same patch, however notably [this PR fetches the patches](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971188958) since they are already merged upstream (just not in a release yet).
The [issue about patches I mentioned in nh2's PR](https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2467430523) is present in your branch too, meaning if you expose *ceph-common* via *passthru* you can see a distinct lack of the *cryptotools* subdirectory and all of its code.
Implicitly this means you cannot override the Python code at all from within calling Nix code (e.g. via *overrideAttrs*), which makes testing patches more difficult[^patches].

[^patches]: Or, y'know, just generally carrying patches as a user. I usually end up with 1-5 patches at the end of every major release because _something_ seems to always get merged but not released. YMMV tho.

The branch also does not include [the two dependencies I mentioned earlier](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971271148) (*xmltodict* and *jsmepath*), meaning there are likely more missing dependencies (getting a fresh list of all dependencies is on my list for this PR).

To sum it up, while I appreciate the work, the Ceph package requires some changes which have yet to be made, most importantly a unified handling of patches (which this PR here actually has, although in a very awkward way) for C++ and Python code.
A reasonable way to handle this will be using a separate scope for all Ceph packages[^newscope], with the source code being its own package for instance.
This allows any calling code to use *overrideScope* to basically introspect into the entire package set and override at a lower level i.e. override the source code used by other packages.
It will also allow us to carry custom packages (like rocksdb) within that scope without having to constantly play `'` games by calling things `rocksdb'`, we can just override the package in the scope, which in turn allows calling code to also do that.

[^newscope]: `lib.makeScope pkgs.newScope` basically
