From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security.wrappers: world-readable setuid binaries
Date: Fri, 01 May 2026 11:32:26 +0000
Message-ID: <515385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515385
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, the `security.wrappers` module is used primarily to make setuid (SUID) binaries work on NixOS. I have noticed that the standard policy seems to be to have those SUID binaries have `r-s--x--x` permissions, so they are only readable to the owner (`root`), but world-executable.

However, I have noticed that there are some binaries that do not seem to follow this policy. For my installation, these are `cups-pdf` and `dbus-daemon-launch-helper` (although the latter is not world-executable, so maybe that is a special case).

I am not sure if there are any particular reasons for these differences. Maybe it would be good to add some kind of tests or warnings in those cases. (We could then also catch the obviously fatal case of group/world-*writable* binaries.)

---

To check your own NixOS system for more potential candidates, run `ls -l /run/wrappers/bin` and check for binaries that are group- or world-readable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515385
