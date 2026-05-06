From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test disk timeout, kernel panic
Date: Wed, 06 May 2026 17:24:43 +0000
Message-ID: <514181.c4390443523@nixpkgs.nixlore.dev>
In-Reply-To: <514181@nixpkgs.nixlore.dev>
References: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181#issuecomment-4390443523
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. What is the use case for `services.udev.enable = false;`? This option seems to have a number of problems, and should probably not be user-facing.

- In stage 2, `services.udev.enable = false;` only prevents NixOS from configuring udev rules. It's still in the boot chain and will be started and will process the udev rules that are shipped with systemd. That's not really what I would call "disabled", so the option seems to not do what it says there.
- In scripted stage 1, `services.udev.enable = false;` does absolutely nothing. It still ends up using udev just as it would with `services.udev.enable = true;`. Again, not what I would call "disabled".
- In systemd stage 1, `services.udev.enable = false;` does actually remove udev from the initrd essentially completely (the binary and the rules with systemd are still copied in, but they don't run). This is the most true to what the option suggests, but as we see in this issue, disabling udev in initrd is rather nonsense.

The option was added so that container configs could avoid needlessly configuring udev, because udev doesn't run in containers. My inclination is to hide this option as `internal` and not support its use outside of nixpkgs, probably even asserting it be enabled in systemd stage 1. systemd and NixOS both depend on udevd; it's one of the few things about systemd that is not optional. So we can't really support disabling it except in environments like containers where it actually doesn't do anything.
