From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Wed, 23 Sep 2026 14:33:12 +0000
Message-ID: <549241.c5796763231@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5796763231
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but `powerdevil` _is_ included `environment.systemPackages` if you run `plasma` and set `config.powerManagement.enable`...
> 
> doesn't `dbus` read everything under `/run/current-system/sw/share/dbus-1`? i thought it did...

One of the changes in this PR is exactly that we will no longer put the dbus config files under `/run/current-system/sw`, so you need to explicitly register derivations that have dbus config files in the nixos module, just like we do already for systemd and udev.
