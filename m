From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/resolved: move warnings into config section
Date: Mon, 19 Jan 2026 00:44:27 +0000
Message-ID: <481484.patch.f82ffafa51cc@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484/commits/f82ffafa51ccc9178aade8a8acc26c1cc5559a03
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 51e38138a2a4..863038a250e8 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -77,11 +77,6 @@ in
       [ "services" "resolved" "dnsovertls" ]
       [ "services" "resolved" "settings" "Resolve" "DNSOverTLS" ]
     )
-    {
-      warnings = optional (
-        cfg.extraConfig != ""
-      ) "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
-    }
   ];
 
   options = {
@@ -170,6 +165,10 @@ in
         }
       ];
 
+      warnings = optional (
+        cfg.extraConfig != ""
+      ) "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
+
       users.users.systemd-resolve.group = "systemd-resolve";
 
       # add resolve to nss hosts database if enabled and nscd enabled
