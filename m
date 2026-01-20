From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/polkit: add `packages` option
Date: Tue, 20 Jan 2026 07:27:19 +0000
Message-ID: <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
In-Reply-To: <481862@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862/commits/8615daad62eab9a8f1243e7eff13e39d8008e03f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/security/polkit.nix             | 51 ++++++++++++++++---
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0f0c252654b1..8a712dde5677 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -81,6 +81,8 @@
 
 - `security.polkit.enablePkexecWrapper` has been introduced, making the `pkexec` setuid wrapper opt-in.
 
+- `security.polkit` has gotten a new option `security.polkit.packages`. This makes it impossible to write polkit rules and actions through `environment.etc."polkit-1/{actions,rules.d}/*"`. Additional rules can likely be moved to `security.extraConfig`, actions will have to be added to `security.polkit.packages` by using functions like `pkgs.writeTextDir`. See the option documentation for an example.
+
 - Apache Kafka has dropped support for ZooKeeper mode. The `apacheKafka_3_9` and `apacheKafka_4_0` packages have been removed, as every remaining packaged version is KRaft-only. The `services.apache-kafka.zookeeper` option (previously an alias for `services.apache-kafka.settings."zookeeper.connect"`) has been removed; migrate your cluster to [KRaft](#module-services-apache-kafka-kraft) mode instead.
 
 - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 94237502160e..170df4083754 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -62,6 +62,28 @@ in
       '';
     };
 
+    packages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression ''
+        with pkgs; [
+          udisks
+          rtkit
+          (writeTextDir "share/polkit-1/rules.d/20-other.rules" '''
+            ...
+          ''')
+          (writeTextDir "share/polkit-1/actions/org.example.MyService1.policy" '''
+            ...
+          ''')
+        ]
+      '';
+      description = ''
+        Packages containing polkit rulesets and actions to be added to the system.
+
+        The items should be located in {file}`@out@/share/polkit-1/` in the packages specified.
+      '';
+    };
+
     extraConfig = mkOption {
       type = types.lines;
       default = "";
@@ -114,7 +136,7 @@ in
     systemd.services.polkit = {
       restartTriggers = [ config.system.path ];
       reloadTriggers = [
-        config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
+        config.environment.etc."polkit-1".source
       ];
       serviceConfig.ExecStart = [
         # nuke default ExecStart
@@ -162,16 +184,29 @@ in
     # The polkit daemon reads action/rule files
     environment.pathsToLink = [ "/share/polkit-1" ];
 
+    environment.etc."polkit-1".source = pkgs.symlinkJoin {
+      name = "polkit-rules";
+      paths = [
+        cfg.packages
+        (pkgs.linkFarm "polkitd-conf-dir" {
+          "share/polkit-1/polkitd.conf" = iniFmt.generate "polkitd.conf" cfg.settings;
+        })
+      ];
+      stripPrefix = "/share/polkit-1";
+    };
+
     # PolKit rules for NixOS.
-    environment.etc."polkit-1/rules.d/10-nixos.rules".text = ''
-      polkit.addAdminRule(function(action, subject) {
-        return [${lib.concatStringsSep ", " (map (i: "\"${i}\"") cfg.adminIdentities)}];
-      });
+    security.polkit.packages = [
+      # TODO: validation on compilation (at least against typos)
+      (pkgs.writeTextDir "share/polkit-1/rules.d/10-nixos.rules" ''
+        polkit.addAdminRule(function(action, subject) {
+          return [${lib.concatStringsSep ", " (map (i: "\"${i}\"") cfg.adminIdentities)}];
+        });
 
-      ${cfg.extraConfig}
-    ''; # TODO: validation on compilation (at least against typos)
+        ${cfg.extraConfig}
+      '')
+    ];
 
-    environment.etc."polkit-1/polkitd.conf".source = iniFmt.generate "polkitd.conf" cfg.settings;
     security.pam.services.polkit-1 = { };
 
     security.wrappers.pkexec = {
