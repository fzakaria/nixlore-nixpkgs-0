From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lxc: fix CVE-2026-100395
Date: Wed, 11 Nov 2026 10:46:29 +0000
Message-ID: <586672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586672
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the two upstream fixes ([lxc/lxc@6424a91](https://github.com/lxc/lxc/commit/6424a91a55efc54edc25ca46e9165bd9f35b50b7), [lxc/lxc@fa12709](https://github.com/lxc/lxc/commit/fa12709a79c2b63b3918297d7505108fcc840eb6)) as fetchpatches until a release contains them; drop them on the next version bump. Built on x86_64-linux, both patches apply cleanly and the test suite passes.

lxc-copy's hostname write followed a symlink preserved from the source rootfs, letting a privileged clone of an untrusted container truncate and overwrite an arbitrary host file.

Related to #584407
See https://github.com/lxc/lxc/security/advisories/GHSA-r23j-58gg-pjjc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586672
base-commit: eac61b95c54461bf7d7a0701e3629a0849f419dd
