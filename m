From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana.offlineCache: fails with hash mismatch
Date: Sun, 15 Feb 2026 10:34:37 +0000
Message-ID: <490623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490623
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On recent staging (0e2f1f46732ff465771c1dbcf97e773087d56794), building `grafana.offlineCache` fails like this:
```
Success:  https://registry.npmjs.org/@pkgjs/parseargs/-/parseargs-0.11.0.tgz
Fail:     https://registry.npmjs.org/@fingerprintjs/fingerprintjs/-/fingerprintjs-3.4.2.tgz
  expected: 14117347b17ae359a62bb81baf8840018e8e65a97c372835819ab1a947c10b907e9e369b3c02b0359f6298a379916475aa12e61989f2def57709a50facd341f0
  got:      96154c75f58ff57f8adbb55fa860ecb3a1ab18e864d68d9d98b4b268faacde0a9659b345fa5ad2de1be14ba0d2e2ec607c2bda6babd2283aaaac512eda1b7ab0
```
Because I got confused myself at first: this is an error __inside__ the build, not a FOD hash mismatch!

Traced this down do the following commit with `git bisect`:
```
❯ ~/Projects/nixpkgs bisect/bad^2 [bisect] → g bisect bad 
231eaebd4d1f3d911799988f54d55e861fda633b is the first bad commit
commit 231eaebd4d1f3d911799988f54d55e861fda633b (HEAD)
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Tue Feb 3 22:25:08 2026 +0000

    zlib-ng: 2.3.2 -> 2.3.3

 pkgs/by-name/zl/zlib-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
cc @yuyuyureka (yarn-berry-fetcher maintainer)
cc @Izorkin (zlib-ng maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490623
