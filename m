From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: add reload triggers
Date: Sat, 07 Nov 2026 14:25:19 +0000
Message-ID: <584510.patch.964719d0cfc5@nixpkgs.nixlore.dev>
In-Reply-To: <584510@nixpkgs.nixlore.dev>
References: <584510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584510/commits/964719d0cfc5080d65f46cc35f7b59ea8dce7856
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index 530db3f399ce..7e531940ef2f 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -881,6 +881,18 @@ in
                 "crowdsec-setup.service"
               ];
 
+              reloadTriggers = [
+                cfg.user
+                cfg.group
+                cfg.package
+                cfg.extraGroups
+                cfg.name
+                cfg.readOnlyPaths
+
+                (builtins.toJSON cfg.hub)
+                (builtins.toJSON cfg.settings)
+              ];
+
               environment = {
                 LANG = "C";
                 LC_ALL = "C";
