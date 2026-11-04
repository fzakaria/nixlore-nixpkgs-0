From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix hash
Date: Wed, 04 Nov 2026 15:48:46 +0000
Message-ID: <582675.r5771335190@nixpkgs.nixlore.dev>
In-Reply-To: <582675@nixpkgs.nixlore.dev>
References: <582675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582675#pullrequestreview-5771335190
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on my machine:

```kdl
patches {
	opencode-hash "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/582675.patch"
}
inputs {
	nixpkgs gc=track {
		archive {
			url "https://releases.nixos.org/nixos/unstable/{{fresh_value}}/nixexprs.tar.zst"
			mirrors "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/releases/nixos-unstable%40{{fresh_value}}/nixexprs.tar.zst"
		}
		hash algorithm=SHA-256
		patches opencode-hash
		fresh-cmd {
			$ curl -Ls --http2 --compressed -o "/dev/null" -w "%{url_effective}" "https://channels.nixos.org/nixos-unstable"
			| awk "-F/" "{print $NF}"
		}
	}
}
```

```console
$ nixos-rebuild --sudo switch --no-flake --file ~/nixcfg/host/$(hostname)
building the system configuration...
Starting [systemd-run] /nix/store/sbkyqd85aqam5g9ddyk3pphmf6vvjk01-nixos-system-manju-26.11pre1107793.1d060086d60c/bin/switch-to-configuration switch...
Started [systemd-run] /nix/store/sbkyqd85aqam5g9ddyk3pphmf6vvjk01-nixos-system-manju-26.11pre1107793.1d060086d60c/bin/switch-to-configuration switch.
Checking switch inhibitors... done
Skipping "/boot/EFI/systemd/systemd-bootx64.efi", same boot loader version in place already.
Skipping "/boot/EFI/BOOT/BOOTX64.EFI", same boot loader version in place already.
switching to system configuration /nix/store/sbkyqd85aqam5g9ddyk3pphmf6vvjk01-nixos-system-manju-26.11pre1107793.1d060086d60c
activating the configuration...
setting up /etc...
reloading user units for toastal...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: mandb.service, NetworkManager-dispatcher.service, nix-gc.service
finished switching to system configuration /nix/store/sbkyqd85aqam5g9ddyk3pphmf6vvjk01-nixos-system-manju-26.11pre1107793.1d060086d60c
nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Done. The new configuration is /nix/store/sbkyqd85aqam5g9ddyk3pphmf6vvjk01-nixos-system-manju-26.11pre1107793.1d060086d60c
```

Reviewed-by: toastal <toastal@users.noreply.github.com>
