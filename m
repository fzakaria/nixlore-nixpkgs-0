From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix pcsc-spy interpreter
Date: Sun, 20 Sep 2026 13:36:38 +0000
Message-ID: <560165.r5260560361@nixpkgs.nixlore.dev>
In-Reply-To: <560165@nixpkgs.nixlore.dev>
References: <560165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560165#pullrequestreview-5260560361
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, tested it and it works.

However, during tests, I discovered that `pcsc-spy` executable is not in the `pcsclite` derivation but in the `pcsclite-dev` derivation instead.

```
$ nix shell -i --store /tmp/test github:VykosMolt/nixpkgs/fix-pcsc-spy-interpreter#pcsclite nixpkgs#bashInteractive --command bash
bash-5.3$ which pcscd
/run/current-system/sw/bin/pcscd
bash-5.3$ ls -l $(which pcscd)
lrwxrwxrwx 1 nobody nogroup 80 Jan  1  1970 /run/current-system/sw/bin/pcscd -> /nix/store/1n604kc8fivc4k58ra7b3pn78jj8fjd2-pcsclite-with-polkit-2.4.1/bin/pcscd
bash-5.3$ which pcsc-spy
which: no pcsc-spy in (/run/wrappers/bin:/.nix-profile/bin:/nix/profile/bin:/.local/state/nix/profile/bin:/etc/profiles/per-user//bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
bash-5.3$ find /tmp/test -type f -name pcsc-spy
/tmp/test/nix/store/7wrhdis388cmq6c8344wanldmp3d8qlc-pcsclite-2.4.1-dev/bin/pcsc-spy
/tmp/test/nix/store/ynb1266mhkyfrvd7g827khgg9n47lyi5-source/src/spy/pcsc-spy
bash-5.3$
```

I'm not sure it is correct. Is it?

Related:
- https://github.com/NixOS/nix/issues/7182
- Git blame: https://github.com/NixOS/nixpkgs/commit/3784fd5e46064408c73701edc1bed34c3ba37838
