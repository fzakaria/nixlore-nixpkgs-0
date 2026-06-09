From: "parzivale" <parzivale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos modules: annotate with _class = "nixos"
Date: Tue, 09 Jun 2026 16:37:39 +0000
Message-ID: <530003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530003
X-GitHub-Login: parzivale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most modules under `nixos/modules/` don't have a `_class = "nixos"` annotation. This means accidentally importing a NixOS module into a different evaluation context (Home Manager, nix-darwin, a custom `evalModules` setup, etc.) fails late and cryptically instead of producing a clear error.

The infrastructure for this has been in place since 23.05 (nixpkgs#197547), and Home Manager already sets `_class = "homeManager"` on its entrypoint so it can catch exactly this kind of mistake, but only if the NixOS module declares what it is. New nixos modules are already doing this (e.g. `nixos/modules/system/service/systemd/system.nix`), so the precedent exists, it just hasn't been applied to the existing tree.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530003
