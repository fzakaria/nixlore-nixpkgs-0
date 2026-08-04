From: "euclidprojects" <euclidprojects@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Refactor Euclid Linux 3D to Budgie+Compiz Architecture
Date: Tue, 04 Aug 2026 03:14:43 +0000
Message-ID: <549013.patch.e595e831a2aa@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/e595e831a2aacb68ca0939affdc64d44bcfc575a
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Completely removed all references and modules for Lumina, MATE, and Plasma desktop environments.
- Implemented `euclid-budgie-compiz` customized X11 desktop session using Budgie Desktop explicitly wrapping Compiz.
- Packaged and integrated the Compiz Reloaded ecosystem into the ISO.
- Added a Unity-style Budgie layout default configuration (vertical left dock, top panel) utilizing dconf profiles.
- Integrated a customized Euclid-3D Icon Theme derived from the official logo in multiple sizes.
- Rebranded the installation to "Euclid Linux 3D Budgie+Compiz" throughout the system (os-release, Welcome app).
- Converted old stub smoke test to an actual Nix evaluation/closure checking script.

Co-authored-by: euclidprojects <305047773+euclidprojects@users.noreply.github.com>
---
 euclid-linux-3d/.gitignore                    |   1 +
 .../assets/branding/euclid-linux-3d-logo.png  | Bin 0 -> 1344067 bytes
 euclid-linux-3d/closure.txt                   |   0
 euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md  |   3 +
 euclid-linux-3d/docs/DESKTOP-FLAVORS.md       |   1 -
 euclid-linux-3d/flake.nix                     |   5 +-
 euclid-linux-3d/modules/branding/default.nix  |  20 +++++
 .../modules/desktop/budgie-config.nix         |  56 +++++++++++++
 euclid-linux-3d/modules/desktop/budgie.nix    |  33 ++++++++
 euclid-linux-3d/modules/desktop/lumina.nix    |  29 -------
 euclid-linux-3d/modules/desktop/mate.nix      |  29 -------
 euclid-linux-3d/modules/desktop/plasma.nix    |  30 -------
 euclid-linux-3d/overlays/default.nix          |   7 +-
 euclid-linux-3d/overlays/lumina.nix           |   8 --
 .../packages/euclid-icon-theme/default.nix    |  77 ++++++++++++++----
 .../packages/euclid-wallpapers/default.nix    |   6 +-
 .../packages/euclid-welcome/default.nix       |  34 ++++----
 euclid-linux-3d/profiles/budgie-compiz.nix    |  12 +++
 euclid-linux-3d/profiles/lumina-compiz.nix    |   5 --
 euclid-linux-3d/profiles/mate-compiz.nix      |   5 --
 euclid-linux-3d/profiles/plasma.nix           |   5 --
 euclid-linux-3d/tests/boot-smoke-test.sh      |  15 ++--
 22 files changed, 222 insertions(+), 159 deletions(-)
 create mode 100644 euclid-linux-3d/.gitignore
 create mode 100644 euclid-linux-3d/assets/branding/euclid-linux-3d-logo.png
 create mode 100644 euclid-linux-3d/closure.txt
 create mode 100644 euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md
 delete mode 100644 euclid-linux-3d/docs/DESKTOP-FLAVORS.md
 create mode 100644 euclid-linux-3d/modules/branding/default.nix
 create mode 100644 euclid-linux-3d/modules/desktop/budgie-config.nix
 create mode 100644 euclid-linux-3d/modules/desktop/budgie.nix
 delete mode 100644 euclid-linux-3d/modules/desktop/lumina.nix
 delete mode 100644 euclid-linux-3d/modules/desktop/mate.nix
 delete mode 100644 euclid-linux-3d/modules/desktop/plasma.nix
 delete mode 100644 euclid-linux-3d/overlays/lumina.nix
 create mode 100644 euclid-linux-3d/profiles/budgie-compiz.nix
 delete mode 100644 euclid-linux-3d/profiles/lumina-compiz.nix
 delete mode 100644 euclid-linux-3d/profiles/mate-compiz.nix
 delete mode 100644 euclid-linux-3d/profiles/plasma.nix

[nixlore: this patch is 1832402 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/euclid-linux-3d/.gitignore b/euclid-linux-3d/.gitignore
diff --git a/euclid-linux-3d/assets/branding/euclid-linux-3d-logo.png b/euclid-linux-3d/assets/branding/euclid-linux-3d-logo.png
diff --git a/euclid-linux-3d/closure.txt b/euclid-linux-3d/closure.txt
diff --git a/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md b/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md
diff --git a/euclid-linux-3d/docs/DESKTOP-FLAVORS.md b/euclid-linux-3d/docs/DESKTOP-FLAVORS.md
diff --git a/euclid-linux-3d/flake.nix b/euclid-linux-3d/flake.nix
diff --git a/euclid-linux-3d/modules/branding/default.nix b/euclid-linux-3d/modules/branding/default.nix
diff --git a/euclid-linux-3d/modules/desktop/budgie-config.nix b/euclid-linux-3d/modules/desktop/budgie-config.nix
diff --git a/euclid-linux-3d/modules/desktop/budgie.nix b/euclid-linux-3d/modules/desktop/budgie.nix
diff --git a/euclid-linux-3d/modules/desktop/lumina.nix b/euclid-linux-3d/modules/desktop/lumina.nix
diff --git a/euclid-linux-3d/modules/desktop/mate.nix b/euclid-linux-3d/modules/desktop/mate.nix
diff --git a/euclid-linux-3d/modules/desktop/plasma.nix b/euclid-linux-3d/modules/desktop/plasma.nix
diff --git a/euclid-linux-3d/overlays/default.nix b/euclid-linux-3d/overlays/default.nix
diff --git a/euclid-linux-3d/overlays/lumina.nix b/euclid-linux-3d/overlays/lumina.nix
diff --git a/euclid-linux-3d/packages/euclid-icon-theme/default.nix b/euclid-linux-3d/packages/euclid-icon-theme/default.nix
diff --git a/euclid-linux-3d/packages/euclid-wallpapers/default.nix b/euclid-linux-3d/packages/euclid-wallpapers/default.nix
diff --git a/euclid-linux-3d/packages/euclid-welcome/default.nix b/euclid-linux-3d/packages/euclid-welcome/default.nix
diff --git a/euclid-linux-3d/profiles/budgie-compiz.nix b/euclid-linux-3d/profiles/budgie-compiz.nix
diff --git a/euclid-linux-3d/profiles/lumina-compiz.nix b/euclid-linux-3d/profiles/lumina-compiz.nix
diff --git a/euclid-linux-3d/profiles/mate-compiz.nix b/euclid-linux-3d/profiles/mate-compiz.nix
diff --git a/euclid-linux-3d/profiles/plasma.nix b/euclid-linux-3d/profiles/plasma.nix
diff --git a/euclid-linux-3d/tests/boot-smoke-test.sh b/euclid-linux-3d/tests/boot-smoke-test.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/e595e831a2aacb68ca0939affdc64d44bcfc575a.patch
