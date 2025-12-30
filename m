From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: unable to resize logical volume with resizefs option
Date: Tue, 30 Dec 2025 11:06:37 +0000
Message-ID: <465633.c3699030603@nixpkgs.nixlore.dev>
In-Reply-To: <465633@nixpkgs.nixlore.dev>
References: <465633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465633#issuecomment-3699030603
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was likely broken by https://github.com/NixOS/nixpkgs/commit/8c8d4b0eea464f661faaa53283de3f9a6b96c3e0 in https://github.com/NixOS/nixpkgs/pull/429972 @nikstur

I guess we can configure the binary in `/etc/lvm.conf` as a fix. Can you try adding this to your system config:
```
environment.etc."lvm/lvm.conf".text = "global/lvresize_fs_helper_executable = ${pkgs.lvm2.scripts}/lib/libexec/lvresize_fs_helper";
```
