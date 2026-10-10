From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pollaris: init at 1.2.3
Date: Sat, 10 Oct 2026 08:48:25 +0000
Message-ID: <572421.patch.febe8cbc0ba6@nixpkgs.nixlore.dev>
In-Reply-To: <572421@nixpkgs.nixlore.dev>
References: <572421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572421/commits/febe8cbc0ba6debbeac226bb04fb20f7fc898a98
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://framagit.org/pollaris/pollaris

Assisted-by: Claude Code:claude-sonnet-5-5
---
 pkgs/by-name/po/pollaris/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/po/pollaris/package.nix

diff --git a/pkgs/by-name/po/pollaris/package.nix b/pkgs/by-name/po/pollaris/package.nix
new file mode 100644
index 000000000000..445943a2322f
--- /dev/null
+++ b/pkgs/by-name/po/pollaris/package.nix
@@ -0,0 +1,75 @@
+{
+  php,
+  fetchFromGitLab,
+  lib,
+  nixosTests,
+  dataDir ? "/var/lib/pollaris",
+  # Optional customisation, see https://framagit.org/pollaris/pollaris/-/blob/main/docs/administrators/install.md
+  customCss ? null,
+  customJs ? null,
+  customHomeTemplate ? null,
+}:
+
+php.buildComposerProject2 (finalAttrs: {
+  pname = "pollaris";
+  version = "1.2.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "pollaris";
+    repo = "pollaris";
+    tag = finalAttrs.version;
+    hash = "sha256-8eFJbsPWSgHHnKHQOKMv/FjXQeT+gWXmINdPDnL2cwM=";
+  };
+
+  php = php.buildEnv {
+    extensions = (
+      { enabled, all }:
+      enabled
+      ++ (with all; [
+        intl
+        pdo_pgsql
+        zip
+      ])
+    );
+  };
+
+  vendorHash = "sha256-EwJ/rAOa88cZf2jC5YuqVW69tRtokky34nS3ch9zUPc=";
+
+  composerNoPlugins = false; # for Symfony Runtime
+
+  postInstall = ''
+    # Make available the console utility, which is not listed in composer.json.
+    mkdir -p "$out"/bin
+    ln -s "$out"/share/php/pollaris/bin/console "$out"/bin/pollaris-console
+
+    # The cache, logs and configuration must be writable at runtime.
+    rm -rf "$out"/share/php/pollaris/var
+    ln -s ${dataDir} "$out"/share/php/pollaris/var
+    ln -s ${dataDir}/.env.local "$out"/share/php/pollaris/.env.local
+  ''
+  + lib.optionalString (customCss != null) ''
+    ln -s ${customCss} "$out"/share/php/pollaris/public/custom.css
+  ''
+  + lib.optionalString (customJs != null) ''
+    ln -s ${customJs} "$out"/share/php/pollaris/public/custom.js
+  ''
+  + lib.optionalString (customHomeTemplate != null) ''
+    ln -s ${customHomeTemplate} "$out"/share/php/pollaris/templates/home/custom.html.twig
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) pollaris;
+  };
+
+  meta = {
+    description = "Polling tool to plan, organise and make decisions quickly";
+    homepage = "https://pollaris.org";
+    changelog = "https://framagit.org/pollaris/pollaris/-/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "pollaris-console";
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.all;
+  };
+})
