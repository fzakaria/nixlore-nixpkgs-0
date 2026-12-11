From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: gate initrd entries on shell
Date: Fri, 11 Dec 2026 07:45:37 +0000
Message-ID: <600125.r6294901713@nixpkgs.nixlore.dev>
In-Reply-To: <600125@nixpkgs.nixlore.dev>
References: <600125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600125#pullrequestreview-6294901713
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified on x86_64-linux by evaluating `boot.initrd.systemd.contents` and building `config.system.build.initialRamdisk` against base (`44b42c0809`) and this PR (`b88a9dd75a`). With `boot.initrd.systemd.shell.enable = true`, the four `/etc/terminfo/*` entries remain unchanged; with `false`, both `etc/terminfo/*` and `ncurses-6.6/share/terminfo/*` are dropped from the initrd cpio (25,633,116 -> 25,632,304 bytes).

One note on the PR description: `ncurses-6.6/lib/libncursesw.so.6.6` is still pulled into the initrd even under `profiles/bashless.nix` via `initrd-bin-env -> less-710 -> ncurses-6.6` (from `boot.initrd.systemd.extraBin.less` in `nixos/modules/system/boot/systemd/initrd.nix:547`), so this removes the terminfo entries cleanly but a follow-up gating `less` would be needed to drop `ncurses` completely.

Reviewed-by: ravi-arnan <ravi-arnan@users.noreply.github.com>
