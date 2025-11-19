From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] google-compute-image: use systemd-repart for EFI images
Date: Wed, 19 Nov 2025 09:23:03 +0000
Message-ID: <463135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463135
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and enable systemd-boot in that case. Support for other bootloaders
can be added later on if needed.

Support for legacy MBR booting (with GRUB) is retained, but emits a
warning that it will be removed before 25.06 is released unless it
turns out there is a reason it's still needed.

EFI booting has been the default on Google Compute Engine since
April 2020, 5.5 years ago.

Reasons for systemd-repart include not requiring a VM to build images
as well as more flexibility w.r.t. disk layouts compared to
`make-disk-image.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463135
base-commit: f73701131350b69308ceca9c0e052491de8445a0
