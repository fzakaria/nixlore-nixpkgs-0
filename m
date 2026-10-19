From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: fix check with restricted listxattr
Date: Mon, 19 Oct 2026 23:25:37 +0000
Message-ID: <573977.c6279580813@nixpkgs.nixlore.dev>
In-Reply-To: <573977@nixpkgs.nixlore.dev>
References: <573977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573977#issuecomment-6279580813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
composefs> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=199 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/tests/test-random-fuse.sh /build/source/build/tests/../tools
  composefs>  ✀
  composefs> stdout:
  composefs> Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=y
  composefs> Generating root dir
  composefs> Using seed '2ef8eaa1eb9ca490ec145f6518b46bfa'
  composefs> Generating composefs image
  composefs> stderr:
  composefs> mkcomposefs: error accessing /build/lcfs-test.i66lUf/root: Operation not supported
  composefs> 
  composefs> 
  copying path '/nix/store/6l9kbzxwq9ij2lcmwl2qb1jdpqisjr8l-rustc-wrapper-1.99.0' from 'https://cache.nixos.org/'...
  copying path '/nix/store/1jwkiz96iwqdhm4bh2hvgd86ysb0b67q-cargo-1.99.0' from 'https://cache.nixos.org/'...
  copying path '/nix/store/mfsgw4z2xpk8n4lq8y3rw0zbh42fk35k-auditable-cargo-1.99.0' from 'https://cache.nixos.org/'...
  composefs> 6/6 composefs:check-checksums            OK              5.48s
  composefs> 
  composefs> Summary of Failures:
  composefs> 
  composefs> 5/6 composefs:check-random-fuse   FAIL            2.14s   exit status 1
  composefs> 
  composefs> Ok:                5
  composefs> Fail:              1
  composefs> 
  composefs> Full log written to /build/source/build/meson-logs/testlog.txt
  error: Cannot build '/nix/store/kbz1jjycy7d340prl1q60n1fdkr3zzv5-composefs-1.0.8.drv'.
```
