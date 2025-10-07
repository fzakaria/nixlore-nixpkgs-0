From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.2.5 -> 3.2.6
Date: Tue, 07 Oct 2025 19:11:50 +0000
Message-ID: <448677.c3378349488@nixpkgs.nixlore.dev>
In-Reply-To: <448677@nixpkgs.nixlore.dev>
References: <448677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448677#issuecomment-3378349488
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Something is wrong here. The code in this PR is put into the current nixos-unstable but haproxy isn't in the public cache nor builds locally.

(It looks like) The patch applied to the nixpkgs recipe [CVE-2025-11230](https://github.com/NixOS/nixpkgs/commit/dc8a6de5e89bb49ce05b74482d0b034dbf5b7fbf) by @LeSuisse looks already incorporated into v3.2.6 release. Applying the patch another time causes the nix build to fail.

```text
[bert-proesmans@development:~/nix]$ nix shell github:NixOS/nixpkgs/nixos-unstable#haproxy
error: builder for '/nix/store/svk80x6319h9jbrx1h2ib4r3w8fqh4nk-haproxy-3.2.6.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7641mwy7cwmsg543wa0wx87ljqdrrgyc-haproxy-3.2.6.tar.gz
       > source root is haproxy-3.2.6
       > setting SOURCE_DATE_EPOCH to timestamp 1759488529 of file "haproxy-3.2.6/tests/unit/test-sockpair.py"
       > Running phase: patchPhase
       > applying patch /nix/store/4k9lgbyjglj8ksgic4d9ag64ivgjdyil-CVE-2025-11230.patch
       > patching file src/mjson.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file src/mjson.c.rej
       For full logs, run:
         nix log /nix/store/svk80x6319h9jbrx1h2ib4r3w8fqh4nk-haproxy-3.2.6.drv

[bert-proesmans@development:~/nix]$ nix log /nix/store/svk80x6319h9jbrx1h2ib4r3w8fqh4nk-haproxy-3.2.6.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7641mwy7cwmsg543wa0wx87ljqdrrgyc-haproxy-3.2.6.tar.gz
source root is haproxy-3.2.6
setting SOURCE_DATE_EPOCH to timestamp 1759488529 of file "haproxy-3.2.6/tests/unit/test-sockpair.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/4k9lgbyjglj8ksgic4d9ag64ivgjdyil-CVE-2025-11230.patch
patching file src/mjson.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/mjson.c.rej
```

On this topic (out of curiosity); Can anyone explain how this merge got through while the build is _at this point in time_ failing?
Since this is a build failure I expected the r-ryantm bot to fail during update. The build checks on this PR also didn't fail.
