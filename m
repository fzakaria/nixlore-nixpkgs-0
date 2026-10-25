From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pumpkin
Date: Sun, 25 Oct 2026 22:32:38 +0000
Message-ID: <578568.c6404322397@nixpkgs.nixlore.dev>
In-Reply-To: <578568@nixpkgs.nixlore.dev>
References: <578568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578568#issuecomment-6404322397
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Curios we had that sort of issue with the newest release version but not with this one.
>         But its irrelevant since [#560973](https://github.com/NixOS/nixpkgs/pull/560973) is merged to unstable.

this actually did happen on the version that's currently merged into `nixos-unstable` (`pumpkin-0.2.0+26.3-26.51`); `hydra-check` has the following output (showing build failures on hydra for the latest two builds on `0.2.0+26.3-26.51`):

```
Build Status for nixpkgs.pumpkin.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pumpkin.x86_64-linux
✖ (Failed)  pumpkin-0.2.0+26.3-26.51           2026-10-23  https://hydra.nixos.org/build/350395208
✖ (Failed)  pumpkin-0.2.0+26.3-26.51           2026-10-20  https://hydra.nixos.org/build/349715329
✔           pumpkin-0.2.0+26.3-26.51           2026-10-16  https://hydra.nixos.org/build/349292447
✔           pumpkin-0.1.0-unstable-2026-07-25  2026-09-28  https://hydra.nixos.org/build/347386376
✔           pumpkin-0.1.0-unstable-2026-07-25  2026-09-14  https://hydra.nixos.org/build/345155719
✔           pumpkin-0.1.0-unstable-2026-07-25  2026-09-05  https://hydra.nixos.org/build/344471289

Links:
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pumpkin.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pumpkin.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pumpkin.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: fe13242281a67641c0102cdb1087f0ebe586c7df
store_path: /nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source

input: stableBranch
type: Boolean
value: false
```

i did see upstream got a new release, but have yet to test if that fixes this issue or not: https://github.com/Pumpkin-MC/Pumpkin/releases/tag/0.2.1%2B26.3-26.51
