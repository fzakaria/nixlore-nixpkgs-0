From: "tuxcoder" <tuxcoder+git@o-g.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: change mod_muc default to upstream
Date: Sat, 21 Nov 2026 13:04:51 +0000
Message-ID: <591294.patch.67dce4b0e5bf@nixpkgs.nixlore.dev>
In-Reply-To: <591294@nixpkgs.nixlore.dev>
References: <591294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591294/commits/67dce4b0e5bf28908d6fadd789d56baba2defa95
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roomDefaultPublic is in upstream config default false
upstream commit: https://hg.prosody.im/trunk/rev/7277797a4988
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 nixos/modules/services/networking/prosody.nix     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index dae016bf8d0e..1648e3642f4c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,10 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
+  Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
+  Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 4a69906d2779..99b6cdd094df 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -389,7 +389,7 @@ let
       # See https://prosody.im/doc/modules/mod_muc for more details.
       roomDefaultPublic = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = "If set, the MUC rooms will be public by default.";
       };
       roomDefaultMembersOnly = mkOption {
