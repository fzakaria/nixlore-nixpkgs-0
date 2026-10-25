From: "cevdetch" <cevdetch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Standardizing 'x11Support' / 'waylandSupport' flags in leaf desktop packages
Date: Sun, 25 Oct 2026 11:58:38 +0000
Message-ID: <578770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578770
X-GitHub-Login: cevdetch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context
In pure Wayland desktop environments, many leaf packages (media players, status bars, notification daemons, terminals) pull in extensive X11 closures because build flags for X11 are hardcoded or enabled without conditional overrides.

### Proposal
Standardize and introduce `x11Support ? true` and `waylandSupport ? true` arguments in `nixpkgs` starting from leaf packages:
- Keep defaults enabled (`x11Support = true`) so Hydra binary caches are unaffected.
- Pass upstream build flags (e.g. `-Dx11=enabled/disabled` in Meson) conditioned on these arguments.
- Allows users and pure-Wayland NixOS modules to cleanly strip X11 libraries from desktop closures via package overrides.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578770
