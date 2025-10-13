From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Mon, 13 Oct 2025 07:45:56 +0000
Message-ID: <451118.c3396263930@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3396263930
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick context:

- *cpp_redis* had its CMake config completely reworked in https://github.com/ceph/cpp_redis/commit/3bcded90ddd485dd6c6b7a9f2834f04184cdd131
- the above happened after https://github.com/ceph/ceph/commit/7aeac65dc48b9a368d75e7a6af6bfb153425a1f9
- the next change to the *cpp_redis* submodule in *ceph* was to remove it entirely in https://github.com/ceph/ceph/commit/c6ddf8697269973bf78f0b1cf09d94bafe76db67, but this only hits with *ceph* 20.0.0
- therefore: no backportable *ceph/ceph* change we could *fetchpatch*, meaning we will in fact have to touch the files using either third-party or our own patches

Since those are static strings which are unlikely to change (since the next canonical change will probably be the removal of the files), using `substituteInPlace --replace-fail` would be functionally equivalent with some upsides (shorter than a patch, no extra files, no external dependency).

If Ceph 20 were to release right now it'd solve a lot of problems (Python 3.12/PyO3, CMake, also Arrow I think), but [Tentacle is currently in an RC1 phase](https://tracker.ceph.com/projects/ceph-releases/issues?utf8=%E2%9C%93&set_filter=1&sort=id%3Adesc&f%5B%5D=status_id&op%5Bstatus_id%5D=o&f%5B%5D=tracker_id&op%5Btracker_id%5D=%3D&v%5Btracker_id%5D%5B%5D=5&f%5B%5D=subject&op%5Bsubject%5D=%7E&v%5Bsubject%5D%5B%5D=20&f%5B%5D=&c%5B%5D=project&c%5B%5D=tracker&c%5B%5D=status&c%5B%5D=priority&c%5B%5D=subject&c%5B%5D=assigned_to&c%5B%5D=updated_on&c%5B%5D=category&c%5B%5D=fixed_version&group_by=&t%5B%5D=).

This is not a review, just context.
