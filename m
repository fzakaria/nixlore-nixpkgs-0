From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid using `default.target` in typical system-level systemd unit
Date: Mon, 02 Mar 2026 03:19:01 +0000
Message-ID: <495691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495691
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from `man systemd.special`:

> default.target
>     The default unit systemd starts at bootup. Usually, this should be aliased (symlinked) to multi-user.target or graphical.target. See bootup(7) for more discussion.
>     ...
>     For typical unit files please set "WantedBy=" to a regular target (like multi-user.target or graphical.target), instead of default.target, since such a service will also be run on special boots like on system update, emergency boot...


We should replace `default.target` with `multi-user.target` or `graphical.target` in typical system-level systemd units.

Note that:
- This only applies to system-level (not user-level) systemd units.
- This issue is only about `default.target` usage in Nixpkgs.  (Currently, `WantedBy` shipped by upstream units are ignored, see #81138.  Feel free to fix default.target in upstream units though.)

I did a quick search against 786cce0a95d4e2124e25dfd80800e1642a89ec09 (2026-03-02) and found the following seemingly wrong modules:

- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/security/pam.nix#L2371
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/network-filesystems/kubo.nix#L433
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/network-filesystems/ipfs-cluster.nix#L87
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/misc/redlib.nix#L94
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/misc/ananicy.nix#L169
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/networking/gokapi.nix#L85
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/networking/byedpi.nix#L34
- https://github.com/NixOS/nixpkgs/blob/93178f6a00c22fcdee1c6f5f9ab92f2072072ea9/nixos/modules/services/hardware/brltty.nix#L11
- https://github.com/NixOS/nixpkgs/blob/a72d9bccab80ca851bd08267d98ec846d7502591/nixos/modules/tasks/filesystems/zfs.nix#L981

After fixing all usages in Nixpkgs, probably we should come up with a way to discourage/prevent new code from using default.target again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495691
