From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: ln ext bins to $out for discoverability
Date: Sun, 26 Apr 2026 12:04:08 +0000
Message-ID: <513682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513682
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change shouldn't increase the closure size except for a few bytes for the symlinks, since the binaries are already included in the package anyway. And it will cause e.g. androiddump to appear on https://search.nixos.org/ while also offering adding all the extcap binaries to your path when using wireshark from a nix-shell.

the change is guarded behind a optional flag for stdenv.hostPlatform.isLinux, because darwin doesn't appear to ship the extra bins. I don't currently have a darwin system on hand for testing. But used:

```bash
curl https://cache.nixos.org/nar/0m8147jar72c94gs1ryfrigiiq0gn52dqpw3f3bbnp0rhk3xb4q4.nar.xz -o /tmp/wireshark.nar.xz
cat wireshark.nar.xz | xz -dc | nix-store --restore /tmp/darwin-wireshark
tree /tmp/darwin-wireshark
```

to check that this is the case.
the CNO url was derived from
https://cache.nixos.org/iy72vcwvwd2inhsmqvpsi451fph85gzi.narinfo by looking at the latest build results of wireshark from HNO for aarch64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513682
base-commit: e65f66f73817ceb93479a8375c44eaecd267d6d0
