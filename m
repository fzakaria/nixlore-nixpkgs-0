From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Tue, 30 Sep 2025 03:27:29 +0000
Message-ID: <440720.c3349801207@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3349801207
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, with [this gdm fixup](https://github.com/NixOS/nixpkgs/commit/e5eb94a013b3707210833890ea7c6952233ca54c) there is still:

```
machine # [    6.482947] gdm-launch-environment][866]: pam_succeed_if(gdm-launch-environment:auth): 'user' resolves to 'gdm-greeter'
machine # [    6.485820] gdm-launch-environment][866]: pam_succeed_if(gdm-launch-environment:auth): requirement "user ingroup gdm" not met by user "gdm-greeter"

...
In [3]: machine.execute('id gdm-greeter')
Out[3]: (0, 'uid=60578(gdm-greeter) gid=132(gdm) groups=132(gdm)\n')
```

(I commented out the `autoLogin` lines in `nixos/tests/gnome.nix`, this is built on `build-box.nix-community.org`)
