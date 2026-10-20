From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php.buildComposerProject2: use cacert for vendored composer/ca-bundle
Date: Tue, 20 Oct 2026 21:46:01 +0000
Message-ID: <576561.patch.9a579e429cbb@nixpkgs.nixlore.dev>
In-Reply-To: <576561@nixpkgs.nixlore.dev>
References: <576561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576561/commits/9a579e429cbb0f202f246740753f7380041a5dc0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many PHP applications vendor composer/ca-bundle. It uses
SSL_CERT_FILE, SSL_CERT_DIR, openssl.cafile and well-known system
paths first. If none of them is usable (for example a container
without /etc/ssl, or a sandbox without cacert), it uses its vendored
res/cacert.pem. That copy does not get cacert updates.

Replace every vendored copy with a symlink to the cacert bundle in the
install hook. This also covers composer, so remove its own symlink.

Ref: #576541

Assisted-by: Claude Code (claude-opus-5)
---
 .../php/builders/v2/hooks/composer-install-hook.sh            | 4 ++++
 pkgs/build-support/php/builders/v2/hooks/default.nix          | 1 +
 pkgs/development/php-packages/composer/default.nix            | 4 ----
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
index 1a4f32f63cc8..7750cf51cba4 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
@@ -101,6 +101,10 @@ composerInstallInstallHook() {
   mkdir -p "$out"/share/php/"${pname}"
   cp -r . "$out"/share/php/"${pname}"/
 
+  # composer/ca-bundle uses its vendored bundle when it finds no system CA store.
+  find "$out"/share/php/"${pname}" -path "*/composer/ca-bundle/res/cacert.pem" \
+    -exec ln -sf @caBundle@ {} \;
+
   # Create symlinks for the binaries.
   mapfile -t BINS < <(jq -r -c 'try (.bin[] | select(test(".bat$")? | not) )' composer.json)
   for bin in "${BINS[@]}"; do
diff --git a/pkgs/build-support/php/builders/v2/hooks/default.nix b/pkgs/build-support/php/builders/v2/hooks/default.nix
index 57d46c17e3f6..675a6980abd1 100644
--- a/pkgs/build-support/php/builders/v2/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v2/hooks/default.nix
@@ -42,6 +42,7 @@ in
       # inputs do not cause us to find the wrong `diff`.
       cmp = "${lib.getBin buildPackages.diffutils}/bin/cmp";
       phpScriptUtils = lib.getExe php-script-utils;
+      caBundle = "${cacert}/etc/ssl/certs/ca-bundle.crt";
     };
     meta.license = lib.licenses.mit;
   } ./composer-install-hook.sh;
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 9e3bce07dad9..4084934a6698 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -5,7 +5,6 @@
   php,
   makeBinaryWrapper,
   _7zz,
-  cacert,
   curl,
   gitMinimal,
   unzip,
@@ -38,9 +37,6 @@ php.buildComposerProject2 (finalAttrs: {
   vendorHash = "sha256-zyHcFkBTCy68hP9yt3clTE5WcOae9VTIPbdgeCArtag=";
 
   postInstall = ''
-    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt \
-      $out/share/php/composer/vendor/composer/ca-bundle/res/cacert.pem
-
     wrapProgram $out/bin/composer \
       --prefix PATH : ${
         lib.makeBinPath [
