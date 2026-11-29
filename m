From: "fire833" <kttpsy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.jeanp413.open-remote-ssh: init at 0.6.2
Date: Sun, 29 Nov 2026 22:58:43 +0000
Message-ID: <595270.patch.289d605f18a5@nixpkgs.nixlore.dev>
In-Reply-To: <595270@nixpkgs.nixlore.dev>
References: <595270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595270/commits/289d605f18a53f413a3e4a207e49e6be6fcecb58
X-GitHub-Login: fire833
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/jeanp413/open-remote-ssh/releases/tag/v0.6.2
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../jeanp413.open-remote-ssh/default.nix      | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jeanp413.open-remote-ssh/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 231ec6797ded..fdd7e251c1c2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2561,6 +2561,8 @@ let
         };
       };
 
+      jeanp413.open-remote-ssh = callPackage ./jeanp413.open-remote-ssh { };
+
       jebbs.plantuml = callPackage ./jebbs.plantuml { };
 
       jeff-hykin.better-nix-syntax = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/jeanp413.open-remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/jeanp413.open-remote-ssh/default.nix
new file mode 100644
index 000000000000..a96a5d6e8cc8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jeanp413.open-remote-ssh/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchurl,
+  vscode-utils,
+}:
+
+let
+  version = "0.6.2";
+in
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "jeanp413";
+    name = "open-remote-ssh";
+    inherit version;
+  };
+
+  # Not published on the Visual Studio Marketplace, only on Open VSX and GitHub releases.
+  vsix = fetchurl {
+    url = "https://github.com/jeanp413/open-remote-ssh/releases/download/v${version}/open-remote-ssh-${version}.vsix";
+    hash = "sha256-DvlV63bVU2Y74W4noYFPpOyl+XYMvHyVh05IXH8zYkg=";
+  };
+
+  meta = {
+    changelog = "https://github.com/jeanp413/open-remote-ssh/releases/tag/v${version}";
+    description = "Visual Studio Code extension to use any remote machine with an SSH server as your development environment";
+    downloadPage = "https://open-vsx.org/extension/jeanp413/open-remote-ssh";
+    homepage = "https://github.com/jeanp413/open-remote-ssh";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
