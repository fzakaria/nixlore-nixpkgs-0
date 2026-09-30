From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Removing `systemdMinimal`
Date: Wed, 30 Sep 2026 15:42:11 +0000
Message-ID: <568707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568707
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemdMinimal was initially introduced to break cyclic dependencies in the systemd build. Ever since we have `systemdLibs` this has become unnecessary. We can simply leverage `systemdLibs` to break the cyclic dependencies.

We currently needlessly build systemd three times when we build systemd. systemdMinimal has very unclear usage semantics: it is unclear when to use systemdMinimal or systemdLibs or indeed the full systemd. This also leads to a somewhat bloated closure since a normal system will usually include all three of these.

I propose to completely remove systemdMinimal. If a package needs a library (libsystemd or udev) it should use systemdLibs. If a package needs a path from systemd (systemctl or udevadm) it should use the full systemd package directly (since this will be in the closure anyways) or read the path from PATH or use `/run/current-system/sw/bin/systemctl`.

We should introduce a new systemdUdevCheckHook that is solely used for udevCheckHook and never should be part of a runtime closure. It makes sense to have this as a separate package is because the udevCheckHook actually needs more than systemdMinimal (at least withKmod).

Related to #569856 as it will also help reduce re-builds.

## Open PRs

- #588294
- #588329

cc @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568707
