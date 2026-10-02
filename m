From: "chorongi" <chorongi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: passes unrecognized option '--output=cat' to systemd-run
Date: Fri, 02 Oct 2026 06:22:57 +0000
Message-ID: <569311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569311
X-GitHub-Login: chorongi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running sudo nixos-rebuild boot (or switch) fails during configuration activation with:
```
systemd-run: unrecognized option '--output=cat'
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --wait --verbose --output=cat --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration <system-path>/bin/switch-to-configuration boot' returned non-zero exit status 1.
```
# Root cause:
In nixos-rebuild-ng, nixos_rebuild/nix.py (line 52) adds "--output=cat" to the systemd-run argument list. systemd-run does not have an --output flag (unlike journalctl), causing systemd-run to immediately exit with status 1.

Metadata:
Nixpkgs commit: c59305bab2065cfecc4944690d9eedbb56f3a9fa
Package: nixos-rebuild-ng-26.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569311
