From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Tue, 15 Sep 2026 06:17:14 +0000
Message-ID: <549241.c5675658785@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5675658785
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how hard it would be to automate finding out which modules are affected. As a *ridiculously* crude attempt:
```
find ./nixos/modules | rg -f <(nix-locate dbus-1/services --minimal | awk -F. '{print "/"$(NF-1)"(\\.nix)?$"}')
```
This lists 51 nixos module files named the same as packages with `dbus-1/services` paths in their outputs. If that's all it is (doubtful), that's not *so* bad.
