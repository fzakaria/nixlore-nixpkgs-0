From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 6
Date: Thu, 13 Nov 2025 08:43:05 +0000
Message-ID: <461020.c3526490560@nixpkgs.nixlore.dev>
In-Reply-To: <461020@nixpkgs.nixlore.dev>
References: <461020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461020#issuecomment-3526490560
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran tests manually on nix-community `x86_64-linux` and `aarch64-linux` servers:

```
[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ nix build --max-jobs 1 --keep-going /home/thefossguy/.cache/nixpkgs-review/pr-461020/nixpkgs#nixosTests.cosmic{,-autologin,-noxwayland,-autologin-noxwayland}
08:39:21|
--------+

[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ uname -m
08:39:57|
--------+
x86_64

[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ ls -l result*
08:40:00|
--------+
lrwxrwxrwx 1 thefossguy users 62 Nov 13 08:39 result -> /nix/store/74bx3c4d4qam0crnv2ziax2diljqpr1j-vm-test-run-cosmic
lrwxrwxrwx 1 thefossguy users 72 Nov 13 08:39 result-1 -> /nix/store/gg1r2rjqy6mgd41lxb8mc65iy65bd0hj-vm-test-run-cosmic-autologin
lrwxrwxrwx 1 thefossguy users 73 Nov 13 08:39 result-2 -> /nix/store/dz2sxia8zv1x74lml7rv7ihxiq036g53-vm-test-run-cosmic-noxwayland
lrwxrwxrwx 1 thefossguy users 83 Nov 13 08:39 result-3 -> /nix/store/5gmniy84phg1a5nxrshkznacc03z8s78-vm-test-run-cosmic-autologin-noxwayland
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ nix build --max-jobs 1 --keep-going /home/thefossguy/.cache/nixpkgs-review/pr-461020/nixpkgs#nixosTests.cosmic{,-autologin,-noxwayland,-autologin-noxwayland}
08:41:24|
--------+

[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ uname -m
08:42:14|
--------+
aarch64

[nix-shell:~/.cache/nixpkgs-review/pr-461020]$ ls -l result*
08:42:22|
--------+
lrwxrwxrwx 1 thefossguy users 62 Nov 13 08:42 result -> /nix/store/ga4i8k94ik02f6v239xdsx9wwsf361av-vm-test-run-cosmic
lrwxrwxrwx 1 thefossguy users 72 Nov 13 08:42 result-1 -> /nix/store/zwp41rypr885jsx8gzc4fbg7km23s87a-vm-test-run-cosmic-autologin
lrwxrwxrwx 1 thefossguy users 73 Nov 13 08:42 result-2 -> /nix/store/6yhbkgvwq6fdi1b84073qhnycnjxl2l6-vm-test-run-cosmic-noxwayland
lrwxrwxrwx 1 thefossguy users 83 Nov 13 08:42 result-3 -> /nix/store/ys80hlmyi98q20qnvx6x1fxbw1blp4q2-vm-test-run-cosmic-autologin-noxwayland
```
