From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] defuddle: rename from defuddle-cli
Date: Thu, 12 Mar 2026 20:45:14 +0000
Message-ID: <499369.patch.2b06f82aaf0c@nixpkgs.nixlore.dev>
In-Reply-To: <499369@nixpkgs.nixlore.dev>
References: <499369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499369/commits/2b06f82aaf0c8c67c4c95c101d14d3f1bda87f75
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defuddle-cli/package.nix | 34 ----------------------
 pkgs/by-name/de/defuddle/package.nix     | 36 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 37 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/de/defuddle-cli/package.nix
 create mode 100644 pkgs/by-name/de/defuddle/package.nix

diff --git a/pkgs/by-name/de/defuddle-cli/package.nix b/pkgs/by-name/de/defuddle-cli/package.nix
deleted file mode 100644
index 9558f99ed414..000000000000
--- a/pkgs/by-name/de/defuddle-cli/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  buildNpmPackage,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-}:
-
-buildNpmPackage rec {
-  pname = "defuddle-cli";
-  version = "0.17.0";
-
-  src = fetchFromGitHub {
-    owner = "kepano";
-    repo = "defuddle";
-    tag = version;
-    hash = "sha256-w1V2xdaE8Htl6NeDyfKLFHOt3UEUuI4eBPW433qD1WI=";
-  };
-
-  npmDepsHash = "sha256-D+Gn9Dcc+YNeRonnKjEcp3BzpxIdwy7J4lJvxefJSvs=";
-
-  # jsdom is both a peerDependency and devDependency; pruning
-  # devDependencies removes it, but the CLI needs it at runtime.
-  dontNpmPrune = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Command line utility to extract clean html, markdown and metadata from web pages";
-    homepage = "https://github.com/kepano/defuddle";
-    license = lib.licenses.mit;
-    mainProgram = "defuddle";
-    maintainers = with lib.maintainers; [ surfaceflinger ];
-  };
-}
diff --git a/pkgs/by-name/de/defuddle/package.nix b/pkgs/by-name/de/defuddle/package.nix
new file mode 100644
index 000000000000..ef1ca4f9e8f1
--- /dev/null
+++ b/pkgs/by-name/de/defuddle/package.nix
@@ -0,0 +1,36 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "defuddle";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "kepano";
+    repo = "defuddle";
+    tag = version;
+    hash = "sha256-w1V2xdaE8Htl6NeDyfKLFHOt3UEUuI4eBPW433qD1WI=";
+  };
+
+  npmDepsHash = "sha256-D+Gn9Dcc+YNeRonnKjEcp3BzpxIdwy7J4lJvxefJSvs=";
+
+  # jsdom is both a peerDependency and devDependency; pruning
+  # devDependencies removes it, but the CLI needs it at runtime.
+  dontNpmPrune = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Command line utility to extract clean html, markdown and metadata from web pages";
+    homepage = "https://github.com/kepano/defuddle";
+    license = lib.licenses.mit;
+    mainProgram = "defuddle";
+    maintainers = with lib.maintainers; [ surfaceflinger ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71ee1c23243e..ea0765fc7464 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -594,6 +594,7 @@ mapAliases {
   deco = throw "'deco' has been removed as it is unused"; # Added 2025-12-18
   deepin = throw "the Deepin desktop environment and associated tools have been removed from nixpkgs due to lack of maintenance"; # Added 2025-08-21
   deepsea = throw "deepsea has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
+  defuddle-cli = warnAlias "defuddle-cli has been renamed to/replaced by 'defuddle'" defuddle; # Added 2026-04-16
   degit-rs = throw "'degit-rs' has been removed because it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-07-11
   deltachat-cursed = throw "'deltachat-cursed' has been renamed to/replaced by 'arcanechat-tui'"; # Converted to throw 2025-10-27
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
