From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/activemq: change type of extraJavaOptions to list of strings
Date: Sun, 21 Dec 2025 23:56:42 +0000
Message-ID: <473125.patch.98cf4ab25e7a@nixpkgs.nixlore.dev>
In-Reply-To: <473125@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125/commits/98cf4ab25e7ac73c45dd508b89796464eff4df2d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md |  2 ++
 nixos/modules/services/amqp/activemq/default.nix  | 12 ++++++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d811f1f8e786..3768b24d48ad 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -498,6 +498,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - The [services.calibre-web](#opt-services.calibre-web.enable) systemd service has been hardened with additional sandboxing restrictions.
 
+- `services.activemq.extraJavaOptions` type was changed to a list of strings for better consistency and flexibility in specifying multiple Java options.
+
 - `services.kanidm` options for server, client and unix were moved under dedicated namespaces.
   For each component `enableComponent` and `componentSettings` are now `component.enable` and
   `component.settings`. The unix module now supports using SSH keys from Kanidm via
diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index b8dc7cd15c5e..ba0758302e4f 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -95,9 +95,13 @@ in
       };
 
       extraJavaOptions = lib.mkOption {
-        type = lib.types.separatedString " ";
-        default = "";
-        example = "-Xmx2G -Xms2G -XX:MaxPermSize=512M";
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "-Xmx2G"
+          "-Xms2G"
+          "-XX:MaxPermSize=512M"
+        ];
         description = ''
           Add extra options here that you want to be sent to the
           Java runtime when the broker service is started.
@@ -142,7 +146,7 @@ in
               lib.mapAttrsToList (name: value: "-D${name}=${value}") cfg.javaProperties
             )
           } \
-          ${cfg.extraJavaOptions} ActiveMQBroker "${cfg.configurationURI}"
+          ${toString cfg.extraJavaOptions} ActiveMQBroker "${cfg.configurationURI}"
       '';
     };
 
