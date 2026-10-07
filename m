From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/orbit: ensure service is using wrapped sudo
Date: Wed, 07 Oct 2026 15:27:45 +0000
Message-ID: <571368.patch.f3c2cbc5b7df@nixpkgs.nixlore.dev>
In-Reply-To: <571368@nixpkgs.nixlore.dev>
References: <571368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571368/commits/f3c2cbc5b7df0a2c285478d6738ee2ea482561a9
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the desktop program to work.
---
 nixos/modules/services/monitoring/orbit.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/orbit.nix b/nixos/modules/services/monitoring/orbit.nix
index bbaa7f3a0627..1327de4af137 100644
--- a/nixos/modules/services/monitoring/orbit.nix
+++ b/nixos/modules/services/monitoring/orbit.nix
@@ -142,6 +142,9 @@ in
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
 
+      # Orbit launches Fleet Desktop in the user's session via sudo.
+      path = lib.optional cfg.desktop.enable "/run/wrappers";
+
       environment = lib.filterAttrs (_: value: value != null) {
         ORBIT_FLEET_URL = cfg.fleetUrl;
         ORBIT_ENROLL_SECRET_PATH = "%d/enroll-secret";
