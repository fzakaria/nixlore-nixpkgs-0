From: "ryan-carpenter" <ryan-carpenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vollkorn directories collide with other fonts on macOS
Date: Mon, 10 Aug 2026 20:06:04 +0000
Message-ID: <551251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551251
X-GitHub-Login: ryan-carpenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vollkorn's `WOFF` and `WOFF2` directories can collide with `woff` and `woff2` directories used by other fonts on macOS, where the directories are not case sensitive.

### Steps to reproduce
1. Attempt to install `vollkorn` and a conflicting font such as `junicode` or `montserrat` on macOS
2. Notice error `> pkgs.buildEnv error: cannot create directory ' ... //share/fonts/woff2': No such file or directory at /nix/store/`

### Solution
Change Vollkorn's `WOFF` directories to lowercase to prevent collision with other fonts.

**Vollkorn directories**
https://github.com/NixOS/nixpkgs/blob/fcb8fcd6bf2d0adecae5bd491afaaaf8311b758d/pkgs/by-name/vo/vollkorn/package.nix#L26
https://github.com/NixOS/nixpkgs/blob/fcb8fcd6bf2d0adecae5bd491afaaaf8311b758d/pkgs/by-name/vo/vollkorn/package.nix#L27

**Other fonts**
https://github.com/NixOS/nixpkgs/blob/fcb8fcd6bf2d0adecae5bd491afaaaf8311b758d/pkgs/by-name/ju/junicode/package.nix#L38
https://github.com/NixOS/nixpkgs/blob/fcb8fcd6bf2d0adecae5bd491afaaaf8311b758d/pkgs/by-name/mo/montserrat/package.nix#L27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551251
