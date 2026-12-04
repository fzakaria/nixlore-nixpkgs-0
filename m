From: "tuxcoder" <tuxcoder+git@o-g.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: change mod_muc default to upstream
Date: Fri, 04 Dec 2026 22:35:05 +0000
Message-ID: <597704.patch.5f57529f8d9c@nixpkgs.nixlore.dev>
In-Reply-To: <597704@nixpkgs.nixlore.dev>
References: <597704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597704/commits/5f57529f8d9cee1e4d3ba6e366ade59c70fe487c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roomDefaultPublic is in upstream config default false
upstream commit: https://hg.prosody.im/trunk/rev/7277797a4988

(cherry picked from commit 67dce4b0e5bf28908d6fadd789d56baba2defa95)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 4 ++++
 nixos/modules/services/networking/prosody.nix     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8cb1acab9bf6..60d4e1d2847d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -302,6 +302,10 @@
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
+- `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
+  Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
+  Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
+
 - `stirling-pdf` has been updated to 3.1.0. The default server build retains
   built-in login and additional features, which include code under the
   [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).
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
