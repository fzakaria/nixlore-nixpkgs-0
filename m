From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-imap-mailstat-exporter: 0.0.1 to 0.7.1
Date: Mon, 06 Jul 2026 18:37:29 +0000
Message-ID: <539034.patch.e36bc9af58f6@nixpkgs.nixlore.dev>
In-Reply-To: <539034@nixpkgs.nixlore.dev>
References: <539034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539034/commits/e36bc9af58f659a675bc4df32cdf959453f1aba7
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/imap-mailstat.nix     | 4 ++--
 .../pr/prometheus-imap-mailstat-exporter/package.nix      | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/imap-mailstat.nix b/nixos/modules/services/monitoring/prometheus/exporters/imap-mailstat.nix
index c5d97dc12238..eaec8041d294 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/imap-mailstat.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/imap-mailstat.nix
@@ -94,8 +94,8 @@ in
     serviceConfig = {
       ExecStart = ''
         ${pkgs.prometheus-imap-mailstat-exporter}/bin/imap-mailstat-exporter \
-          -config ${createConfigFile cfg.accounts} \
-          ${optionalString cfg.oldestUnseenDate "-oldestunseendate"} \
+          --config.file="${createConfigFile cfg.accounts}" \
+          ${optionalString cfg.oldestUnseenDate "--oldestunseen.feature"} \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
diff --git a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
index eab71766d14c..104b52d01c0f 100644
--- a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "imap-mailstat-exporter";
-  version = "0.0.1";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "bt909";
     repo = "imap-mailstat-exporter";
-    tag = "v${version}";
-    hash = "sha256-aR/94C9SI+FPs3zg3bpexmgGYrhxghyHwpXj25x0yuw=";
+    tag = "${version}";
+    hash = "sha256-dinHRHoTVc/0Lu+TzzmfoCyoDZQQhXw8AOlgbH46hm0=";
   };
 
-  vendorHash = "sha256-M5Ho4CiO5DC6mWzenXEo2pu0WLHj5S8AV3oEFwD31Sw=";
+  vendorHash = "sha256-k3FjfIaNm6408I4uqmJpZsGgMiHel+NUtBclbGKTtZ4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
