From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/avahi: Disable wideArea by default (CVE-2024-52615)
Date: Wed, 08 Apr 2026 17:31:34 +0000
Message-ID: <508012.patch.8074d489442e@nixpkgs.nixlore.dev>
In-Reply-To: <508012@nixpkgs.nixlore.dev>
References: <508012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508012/commits/8074d489442e74f748847aadefa7de5e5ee440ea
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mitigates:

 - CVE-2024-52615 / GHSA-x6vp-f33h-h32g
 - CVE-2025-59529 / GHSA-73wf-3xmj-x82q (by not fixing CVE-2024-52615)
---
 nixos/modules/services/networking/avahi-daemon.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 28efc39f8bce..55a90649ba43 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -155,8 +155,12 @@ in
 
     wideArea = lib.mkOption {
       type = lib.types.bool;
-      default = true;
-      description = "Whether to enable wide-area service discovery.";
+      default = false;
+      description = ''
+        Whether to enable wide-area service discovery.
+
+        This is currently disabled by default as a mitigation for `CVE-2024-52615`/`GHSA-x6vp-f33h-h32g`.
+      '';
     };
 
     reflector = lib.mkOption {
