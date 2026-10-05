From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical installer branding (DE screenshots) bloats tarball size
Date: Mon, 05 Oct 2026 15:27:33 +0000
Message-ID: <570549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570549
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a number of screenshots used by the Calamares-based graphical NixOS installer in `pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images` ([permalink](https://github.com/NixOS/nixpkgs/tree/41d8f9e32681a894b2712748d7d5ec7e7561410c/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images))
They've previously already been compressed/optimized in #434243. However, they still make up around 1.6 MiB of near incompressible files, which most likely directly bloats the nixpkgs tarball by that number. I think the consensus is that Nixpkgs tarball size should be limited as much as possible due to the vast resource usage implications. IMO the value of the screenshots does not justify bloating the tarball by 1.6 MiB.

Is there any chance we could simply host these somewhere and fetch them in the build? Perhaps at https://github.com/NixOS/branding? Or perhaps even a small nix-community Git repo?
We could also go back and fetch the files from the revision before the separate repo was archived: https://github.com/NixOS/calamares-nixos-extensions/tree/63620df329c29fafc4928414fcde5d73f5b24f31

Ping @NixOS/marketing-team @vlinkz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570549
