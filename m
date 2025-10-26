From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Sun, 26 Oct 2025 13:21:54 +0000
Message-ID: <443671.c3448516778@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3448516778
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With PR

* #455186

merged, the diff is smaller:

```
# git diff --stat origin/master HEAD pkgs/by-name/ce/ceph/  
 pkgs/by-name/ce/ceph/arrow-cpp-19.nix                                           | 346 --------------------------------------
 pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix               |  36 ----
 pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix                       | 140 ---------------
 ...hon-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch |  44 -----
 pkgs/by-name/ce/ceph/old-python-packages/trustme.nix                            |  52 ------
 pkgs/by-name/ce/ceph/package.nix                                                | 255 ++++++----------------------
 pkgs/by-name/ce/ceph/{ => patches}/boost-1.85.patch                             |   0
 pkgs/by-name/ce/ceph/{ => patches}/boost-1.86-PyModule.patch                    |   0
 pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix                                    | 138 +++++++++++++++
 pkgs/by-name/ce/ceph/rocksdb_7_9/patches/fix-findliburing.patch                 |  29 ++++
 10 files changed, 222 insertions(+), 818 deletions(-)
```
