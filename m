From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable CONFIG_TCP_AO (TCP Authentication Option, RFC 5925) in the default kernel config
Date: Tue, 21 Jul 2026 22:34:41 +0000
Message-ID: <544355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544355
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default NixOS kernel has `CONFIG_TCP_AO` turned off, and I'd like to see it
enabled in `common-config.nix`.

My use case: I'm running BIRD and want to authenticate my BGP sessions with
TCP-AO (RFC 5925) instead of the old, deprecated TCP-MD5. BIRD supports it, but
it needs the kernel compiled with `CONFIG_TCP_AO`. Right now the only way to get
that on NixOS is to override the kernel config, which throws away the binary
cache and makes me compile the whole kernel from source (which takes hours on gha).

Both Debian and Arch already enable it in their stock kernels:
- https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/config/config#L6915
- https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/blob/main/config.x86_64#L1482

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544355
