From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] stalwart: remove refs to `stalwart-mail`
Date: Tue, 20 Jan 2026 00:43:28 +0000
Message-ID: <481815.patch.9dc7450f4758@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815/commits/9dc7450f47587ac555f97615204e9efa268500be
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* re-name systemd service
* update test
---
 nixos/modules/services/mail/stalwart.nix | 6 +++---
 nixos/tests/stalwart/stalwart-config.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 72e4d35e7eb2..1bdc2db6b457 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -180,7 +180,7 @@ in
     ];
 
     systemd = {
-      services.stalwart-mail = {
+      services.stalwart = {
         description = "Stalwart Server";
         wantedBy = [ "multi-user.target" ];
         after = [
@@ -220,8 +220,8 @@ in
           StateDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
 
           # Upstream uses "stalwart" as the username since 0.12.0
-          User = if useLegacyDefault then "stalwart-mail" else "${cfg.user}";
-          Group = if useLegacyDefault then "stalwart-mail" else "${cfg.group}";
+          User = "${cfg.user}";
+          Group = "${cfg.group}";
 
           # Bind standard privileged ports
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
index 343f7d9caab8..7fcbf8aae41c 100644
--- a/nixos/tests/stalwart/stalwart-config.nix
+++ b/nixos/tests/stalwart/stalwart-config.nix
@@ -54,7 +54,7 @@ in
 
       store."rocksdb" = {
         type = "rocksdb";
-        path = "/var/lib/stalwart-mail/data";
+        path = "/var/lib/stalwart/data";
         compression = "lz4";
       };
 
