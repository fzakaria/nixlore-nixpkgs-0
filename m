From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/avahi: Warn when susceptible to CVE-2024-52615
Date: Mon, 01 Jun 2026 18:18:32 +0000
Message-ID: <526815.patch.345da1c81cf7@nixpkgs.nixlore.dev>
In-Reply-To: <526815@nixpkgs.nixlore.dev>
References: <526815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526815/commits/345da1c81cf745888e80c196cf0bc092f3a949d3
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f715bbf5a4de2c4c1914548a657894f57a0a6881)
---
 nixos/modules/services/networking/avahi-daemon.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 28efc39f8bce..8af1489ea4a4 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -279,6 +279,10 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = [
+      (lib.mkIf cfg.wideArea "Enabling `services.avahi.wideArea` exposes this system to `CVE-2024-52615`.")
+    ];
+
     users.users.avahi = {
       description = "avahi-daemon privilege separation user";
       home = "/var/empty";
