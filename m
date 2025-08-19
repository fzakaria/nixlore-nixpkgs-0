From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 19 Aug 2025 10:50:40 +0000
Message-ID: <433154.c3200242830@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3200242830
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I booted my laptop with this patch included and everything looks fine. One weird thing is that none of the `log::info!` calls from the switch-root service made it into the system journal. I do see a log line from the `find-etc` service though. I didn't yet figure out the difference between the two services.

Turns out that I was confused, because with this patch, nixos-init will be used to find the etc overlay image even if `system.nixos-init.enable` is set to false. So when building my system, I saw nixos-init being compiled and included, and I assumed that it was also used for the rest of the initrd stuff, but that wasn't the case.

I now enabled the option and booted again, and I do see the expected log messages. Everything looks fine, except that my nix store is not getting bind mounted. With the current code, when the nix store is not already a mount point, it does not get remounted. On my system `/nix` is a mount point but not `/nix/store`.

This patch fixes it, by also bind mounting the store if it wasn't a mount point: ~~https://github.com/r-vdp/nixpkgs/commit/846344515358df4afc61106b8feb5d59a959b090~~ https://github.com/r-vdp/nixpkgs/commit/55ffd4c589ae2e28597b0c6fec74347f50dbba60
