From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: pin defaultSession so GDM 50 stops bouncing to gnome-session
Date: Fri, 05 Jun 2026 18:10:01 +0000
Message-ID: <528521.patch.7ce9753bd8f7@nixpkgs.nixlore.dev>
In-Reply-To: <528521@nixpkgs.nixlore.dev>
References: <528521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528521/commits/7ce9753bd8f7b4939eefae50efa244a78c69db67
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM 50 falls back to launching `gnome-session` as the user session
command when the AccountsService record has `Session=` empty and
`services.displayManager.defaultSession` is unset. On a Niri-only
machine the spawn fails with ENOENT and the user is bounced back to
the greeter — an indefinite login loop after a fresh install or after
the AccountsService record gets reset.

GDM 49 hit the same fallback path but happened to find gnome-session
on PATH; the user's first session pick then got stashed in
AccountsService and subsequent logins worked. GDM 50's tighter
environment removed the accidental save.

Setting `services.displayManager.defaultSession = lib.mkDefault "niri"`
inside `programs.niri` makes a Niri-only install boot straight into
the compositor. Users running multiple session packages can still
override via a plain assignment.

Refs https://github.com/NixOS/nixpkgs/issues/523332
---
 nixos/modules/programs/wayland/niri.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 31cc485c4e00..67869517d706 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -33,6 +33,14 @@ in
         services = {
           displayManager.sessionPackages = [ cfg.package ];
 
+          # GDM 50 falls back to launching "gnome-session" as the user
+          # session command when neither AccountsService nor displayManager
+          # .defaultSession pins one. On Niri-only setups that produces a
+          # login loop because gnome-session isn't installed. Pin Niri as
+          # the default so it works out of the box; users with multiple
+          # sessions can still override.
+          displayManager.defaultSession = lib.mkDefault "niri";
+
           # Recommended by upstream
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
           gnome.gnome-keyring.enable = lib.mkDefault true;
