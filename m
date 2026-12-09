From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/alertmanager: add maintainer
Date: Wed, 09 Dec 2026 03:39:37 +0000
Message-ID: <599683.patch.03b3d65e5bcb@nixpkgs.nixlore.dev>
In-Reply-To: <599683@nixpkgs.nixlore.dev>
References: <599683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599683/commits/03b3d65e5bcb949a923c3616f5a64b71a08df104
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/alertmanager.nix | 2 ++
 nixos/tests/prometheus/alertmanager.nix                       | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index f38220866159..d2c6ae9d172b 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -38,6 +38,8 @@ let
     ++ (lib.optional (cfg.logFormat != null) "--log.format ${cfg.logFormat}");
 in
 {
+  meta.maintainers = [ lib.maintainers.zowoq ];
+
   imports = [
     (lib.mkRemovedOptionModule [ "services" "prometheus" "alertmanager" "user" ]
       "The alertmanager service is now using systemd's DynamicUser mechanism which obviates a user setting."
diff --git a/nixos/tests/prometheus/alertmanager.nix b/nixos/tests/prometheus/alertmanager.nix
index 794bbb8aab90..fdb3f09d2725 100644
--- a/nixos/tests/prometheus/alertmanager.nix
+++ b/nixos/tests/prometheus/alertmanager.nix
@@ -2,6 +2,7 @@
 
 {
   name = "prometheus-alertmanager";
+  meta.maintainers = [ pkgs.lib.maintainers.zowoq ];
 
   nodes = {
     prometheus =
