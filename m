From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: virtiofsd requires shared memory
Date: Mon, 21 Sep 2026 07:12:36 +0000
Message-ID: <563324.c5756762223@nixpkgs.nixlore.dev>
In-Reply-To: <563324@nixpkgs.nixlore.dev>
References: <563324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563324#issuecomment-5756762223
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks our test-suite:
```
❯ ~/Projects/nixpkgs-2 bisect/bad^2 [bisect] → nix-instantiate -A nixosTests.nixos-test-driver --sandbox-paths /dev/net --builders ''
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/zin1pcp7q472x77z4r408q80hl5wc30q-vm-test-run-Test-that-basic-tests-work-when-busybox-is-installed.drv
/nix/store/4f1j1valcrl3bz6l622qb47px5iyag9x-vm-test-run-nixos-test-driver.console-log.drv
/nix/store/mnw3q7px4w11q73l150aisv2wpqf70rv-vm-test-run-console-timeout.drv
/nix/store/jimfdsqczb2lpkzy81rwlpb473kpz2b7-container-and-vm-test-run-containers.drv
/nix/store/361c7g7hzs5li522if5alvsxwjcjfjv1-ensure-timeout-induced-failure.drv
/nix/store/r09aifdkrkj8p163r993z8wp377m4zfj-vm-test-run-efivars.drv
/nix/store/k1h6vqgli9d9d5b02xfmv337ni6890ig--test-run-extra-python-packages.drv
/nix/store/wqjijf76d567vdypd9afybvyj6hn3m4c-junit-xml-has-correct-testcases.drv
/nix/store/21sx1a6cb0jq3hfjzs93k8jcwfanjxkv-vm-test-run-multi-arch-test.drv
/nix/store/m5jwfmz7afjwbfpn9kkyfzawhm360hgp-vm-test-run-nixos-test-driver.node-name.drv
/nix/store/39ry5yrz8ppy93ac1v4wi5wjyhjfargk-container-test-run-nspawn-daemon-reexec-dbus.drv
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:551:
       … while evaluating strict
         at «internal»:1:551:
       … while evaluating the default value of option `virtualisation.qemu.enableSharedMemory`

       … while evaluating the option `virtualisation.host.pkgs':

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `virtualisation.host.pkgs' is not of type `An evaluation of Nixpkgs; the top level attribute set of packages'. Definition values:
       - In `/home/ma27/Projects/nixpkgs-2/nixos/modules/virtualisation/qemu-vm.nix'

       note: trace involved the following derivations:
       derivation 'nixos-test-driver-options-doc-regression'
       derivation 'nixos-system-nixos-26.11pre-git'
       derivation 'etc'
       derivation 'dbus-1'
       derivation 'system-path'
       derivation 'nixos-configuration-reference-manpage'
       derivation 'options.json'
❯ ~/Projects/nixpkgs-2 bisect/bad^2 [bisect] → g bisect bad
0390e69d8d8569776ceefd5ec424eb8e21dfed85 is the first bad commit
commit 0390e69d8d8569776ceefd5ec424eb8e21dfed85 (HEAD)
Author: Jeremy Fleischman <me@jfly.fyi>
Date:   Mon Sep 14 15:26:22 2026 -0500

    nixos/qemu-vm: virtiofsd requires shared memory
    
    We recently switched to virtiofs for qemu-vms run on Linux
    (https://github.com/NixOS/nixpkgs/pull/552774). I suspect we
    only tested it with nixos tests, which just [happen to enable shared memory](https://github.com/NixOS/nixpkgs/blob/673028b7b1845fb74dab830518892c917634b95a/nixos/lib/testing/driver.nix#L259)
    for the ssh backdoor. However, for folks using qemu-vm.nix outside of nixos
    tests, they'll experience virtiofsd crashing with [some very obtuse
    messages](https://gitlab.com/virtio-fs/virtiofsd/-/work_items/127).
    
    Reported by @fricklerhandwerk in
    <https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5668027063>.

 nixos/modules/virtualisation/qemu-vm.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

```
