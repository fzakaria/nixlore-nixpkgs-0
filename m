From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/initrd: mark `boot.initrd.secrets` as deprecated
Date: Mon, 23 Feb 2026 21:11:38 +0000
Message-ID: <493445.patch.21784300bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <493445@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445/commits/21784300bdc7049ff534c368de4c26d9c4dcbba8
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2605.section.md  |  2 ++
 nixos/modules/system/boot/stage-1.nix            | 16 +++++++---------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f88d88fe2ca0..81329c0141ab 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -193,6 +193,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `services.caddy` now supports setting `httpPort` and `httpsPort` and opening them in the firewall via `openFirewall`.
 
+- `boot.initrd.secrets` is now deprecated in favour of `boot.initrd.secretPaths` and `boot.initrd.extraSecretsHook`.
+
 - The latest available version of Nextcloud is v33 (available as `pkgs.nextcloud33`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.05, `pkgs.nextcloud33` will be installed by default.
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index dd6a46abf283..21137a5790ff 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -659,16 +659,10 @@ in
     boot.initrd.secrets = mkOption {
       default = { };
       type = types.attrsOf (types.nullOr types.path);
+      visible = false;
       description = ''
-        Secrets to append to the initrd. The attribute name is the
-        path the secret should have inside the initrd, the value
-        is the path it should be copied from (or null for the same
-        path inside and out).
-
-        Note that `nixos-rebuild switch` will generate the initrd
-        also for past generations, so if secrets are moved or deleted
-        you will also have to garbage collect the generations that
-        use those secrets.
+        Secrets to append to the initrd. This option has been deprecated in
+        favour of `boot.initrd.secretPaths`.
       '';
       example = literalExpression ''
         { "/etc/dropbear/dropbear_rsa_host_key" =
@@ -873,6 +867,10 @@ in
       }
     ];
 
+    warnings = lib.optional (config.boot.initrd.secrets != { }) ''
+      The option `boot.initrd.secrets` has been deprecated in favour of `boot.initrd.secretPaths`.
+    '';
+
     # Backwards compatibility to the legacy `boot.initrd.secrets` option.
     boot.initrd.secretPaths = lib.mapAttrs' (dest: source: {
       # The legacy boot.initrd.secrets option didn't type-check the attr
