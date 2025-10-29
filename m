From: "Lemm1" <Lemm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 29 Oct 2025 19:57:34 +0000
Message-ID: <449939.c3463632955@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3463632955
X-GitHub-Login: Lemm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max06 Pined my nixpkgs inputs to `6a08e6b` via 
```
nix flake lock --override-input nixpkgs github:NixOS/nixpkgs/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce
```
No package is pinned, and all flake inputs are following nixpkgs, latest BIOS. All tests were done with `boot.initrd.verbose = true;` and `boot.consoleLogLevel = 7;` as I was hoping to get at least a glimpse of an error message. Machine works fine on 6.12 and boots in ~49s (just so I know how long to wait on black screen and try to reach TTY):
```
lemm@lemm /home/lemm > systemd-analyze
Startup finished in 26.256s (firmware) + 3.084s (loader) + 12.006s (kernel) + 7.791s (userspace) = 49.137s
graphical.target reached after 7.762s in userspace.
```

**TC1:** No TPM+systemd-boot
- Disabled AMD fTPM in BIOS setting 
- booted in 6.12, confirmed that TPM2 is disabled: 
```
lemm@lemm /home/lemm/dotfiles/nixos > sudo bootctl status --no-pager | grep "TPM2 Support"
  TPM2 Support: no
```
- Changed kernel from `pkgs.linuxPackages_6_12;` to `pkgs.linuxPackages_latest;`. 
Black screen, wait for 60s and try to switch from GUI to TTY3 via `Ctrl+Alt+F3`, nothing.

**TC2:**  No TPM+GRUB
- With *still TPM disabled,* moved my system to grub 
- booted in new grub 6.12 generation to confirm that it works
- Changed kernel from `pkgs.linuxPackages_6_12;` to `pkgs.linuxPackages_latest;`. 
 
This time the screen is gray with NixOS logo in a corner as it's grub default theme. No logs, wait for 60s and try to switch from GUI to TTY3 via `Ctrl+Alt+F3`, nothing.

P.S. Fun fact `nh` for some reason doesn't reinstall bootloader, it tells you that it created new generation with new bootloader, but it all lies, you need to do it via `nixos-rebuild`.
