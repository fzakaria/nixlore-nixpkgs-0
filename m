From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Fri, 14 Nov 2025 05:53:12 +0000
Message-ID: <460970.rc2525845095@nixpkgs.nixlore.dev>
In-Reply-To: <460970.rc2525200051@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.rc2525200051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525845095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

Using my own system as reference (which uses GNOME) and I checked the difference between going from emacs-nox to emacs-small
```
nix store diff-closures /nix/store/y9vb3aq2bp2nbhhywlzjpwm0hlws7rvs-nixos-system-jasi-asahi-25.11.20251111.9da7f1c /nix/store/wimlq25wavl3ppwp05lynqzvbqxbrnnv-nixos-system-jasi-asahi-25.11.20251111.9da7f1c
emacs-nox: 30.2 → ∅, -454468.6 KiB
emacs-small: ∅ → 30.2, +151546.9 KiB
gsasl: 2.2.2 → ∅, -941.6 KiB
gss: 1.0.4 → ∅, -371.8 KiB
libgccjit: 14.3.0 → ∅, -124338.3 KiB
mailutils: 3.19 → ∅, -15394.0 KiB
shishi: 1.0.3 → ∅, -2823.8 KiB
tree-sitter: 0.25.10 → ∅, -10126.3 KiB
```
In total it's a reduction of 456.9175 MBs or close to half a GB. Most of it is disabling native compilation.

On my minimal system (which is really just my homelab on TTY)
```
[user@jasi-homelab:~/nixos]$ nh os build .
> Building NixOS configuration
fetching git input 'git+file:///home/user/.config/nix/nixos'
warning: Git tree '/home/user/.config/nix/nixos' is dirty
Finished at 00:48:28 after 7s
<<< /run/current-system
>>> /nix/store/64qpg70bgji264fpjvznxs98rzxdn3da-nixos-system-jasi-homelab-25.11.20251111.9da7f1c

CHANGED
[U.] mpfr                   4.2.2 -> 4.2.2 ×2

ADDED
[A.] binutils               2.44, 2.44-lib
[A.] binutils-wrapper       2.44
[A+] emacs-nox              30.2
[A.] expand-response-params <none>
[A.] gcc                    14.3.0
[A*] glibc                  2.40-66-dev
[A.] gmp                    6.3.0
[A.] gpm-unstable           2020-06-17
[A.] gsasl                  2.2.2
[A.] gss                    1.0.4
[A.] isl                    0.20
[A.] libgccjit              14.3.0
[A.] libmpc                 1.3.1
[A.] linux-headers          6.16.7
[A+] mailutils              3.19
[A.] shishi                 1.0.3
[A.] tree-sitter            0.25.10

SIZE: 5.00 GiB -> 5.76 GiB
DIFF: 771 MiB

[user@jasi-homelab:~/nixos]$ nh os build .
> Building NixOS configuration
fetching git input 'git+file:///home/user/.config/nix/nixos'
warning: Git tree '/home/user/.config/nix/nixos' is dirty
Finished at 00:48:54 after 7s
<<< /run/current-system
>>> /nix/store/lnn6zqja5d4znbjp227p0fbxk7ygs7ax-nixos-system-jasi-homelab-25.11.20251111.9da7f1c

ADDED
[A+] emacs-small 30.2

SIZE: 5.00 GiB -> 5.15 GiB
DIFF: 148 MiB

```
623 MB of difference between `emacs-small` and `emacs-nox`

Source: https://codeberg.org/jasi/nixos-personal
