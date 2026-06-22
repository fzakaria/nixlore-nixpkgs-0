From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme-redirect: init at 0.8.1
Date: Mon, 22 Jun 2026 01:27:37 +0000
Message-ID: <531236.c4763968750@nixpkgs.nixlore.dev>
In-Reply-To: <531236@nixpkgs.nixlore.dev>
References: <531236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531236#issuecomment-4763968750
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the correct path for packages to place systemd units in is `$out/lib/systemd/system/` and not `$out/usr/lib/systemd/system` (despite `man 5 systemd.unit/Table 1` telling us the correct load path would be `/usr/lib/` and not `/lib`): https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/nixos/modules/system/boot/systemd.nix#L628

When placing the units there, it is possible to configure NixOS with `systemd.packages = [ pkgs.acme-redirect ]` and systemd will find them. However this option does not populate `sysusers.d` or `tmpfiles.d`, so the service cannot run even if the .service file is found.
