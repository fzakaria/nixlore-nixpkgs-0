From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 17:53:01 +0000
Message-ID: <494583.c4193993852@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4193993852
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last ~~two~~ *three* pushes were (in chronological order):

- adding changes requested via reviews
- a fresh rebase
- fixing the build due to CMake being picky

---

previous error
For reasons as of yet unbeknownst to me my build failed at this point (which is *after* compiling practically the entire thing):
```text
ceph> -- Installing: /nix/store/gjm5q3hdc22is79vjxzkgp02pagdyd39-ceph-20.2.0/share/man/man8/rbd.8
ceph> -- Installing: /nix/store/gjm5q3hdc22is79vjxzkgp02pagdyd39-ceph-20.2.0/share/man/man8/rbd-nbd.8
ceph> -- Installing: /nix/store/gjm5q3hdc22is79vjxzkgp02pagdyd39-ceph-20.2.0/share/man/man8/ceph-immutable-object-cache.8
ceph> CMake Error at systemd/cmake_install.cmake:54 (file):
ceph>   file cannot create directory:
ceph>   /nix/store/3d9vqi18n4dasxzsnpy998bxi67bhw3y-systemd-minimal-libs-259.3/lib/systemd/system.
ceph>   Maybe need administrative privileges.
ceph> Call Stack (most recent call first):
ceph>   cmake_install.cmake:67 (include)
```
Which should be easy enough to identify and fix. I hope.
Currently looking into it.

So yeah, CMake doesn't like getting a type for the path for whatever reason.
When setting `SYSTEMD_SYSTEM_UNIT_DIR` with type *string* it fails, when using *path* it fails, when using *filepath* it also fails.
All of that despite it having type *path* internally in the Ceph configs, which it should inherit as far as I can parse the documentation.

---

If you're going through any of those diffs, this really helps: `--word-diff "--word-diff-regex=[A-Za-z0-9]+|-[A-Za-z0-9]|."`
