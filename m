From: =?utf-8?q?Sergio_Migu=C3=A9ns_Iglesias?= <sergio@lony.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvemap: rename -> vulnx
Date: Wed, 29 Oct 2025 10:08:20 +0000
Message-ID: <456695.patch.e7cecb4ef2b4@nixpkgs.nixlore.dev>
In-Reply-To: <456695@nixpkgs.nixlore.dev>
References: <456695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456695/commits/e7cecb4ef2b4cc2d0a660bbcb55e68074b10590f
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  3 +++
 pkgs/by-name/cv/cvemap/package.nix   | 37 ---------------------------
 pkgs/by-name/vu/vulnx/package.nix    | 38 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 4 files changed, 42 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/cv/cvemap/package.nix
 create mode 100644 pkgs/by-name/vu/vulnx/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ddb0f3a36b34..4dd65c6a4ba9 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -104,6 +104,9 @@
 
 - `wayclip` now uses the `ext-data-control-v1` Wayland protocol instead of `wlr-data-control-unstable-v1`.
 
+- `cvemap` package has been renamed to `vulnx`.
+  `cvemap` is now an alias to `vulnx`.
+
 - `cudaPackages.cudatoolkit-legacy-runfile` has been removed.
 
 - `conduwuit` was removed due to upstream ceasing development and deleting their repository. For existing data, a migration to `matrix-conduit`, `matrix-continuwuity` or `matrix-tuwunel` may be possible.
diff --git a/pkgs/by-name/cv/cvemap/package.nix b/pkgs/by-name/cv/cvemap/package.nix
deleted file mode 100644
index d3fd1cb52541..000000000000
--- a/pkgs/by-name/cv/cvemap/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "cvemap";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "projectdiscovery";
-    repo = "cvemap";
-    tag = "v${version}";
-    hash = "sha256-pzCLzSsAaoiRrTBENnmyqaSyDnHQdDAcTNyaxpc7mt4=";
-  };
-
-  vendorHash = "sha256-4GW1mgwOXbdiDmQoN1yxVOJC8mXpqkKliabWZzvOff4=";
-
-  subPackages = [
-    "cmd/cvemap/"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Tool to work with CVEs";
-    homepage = "https://github.com/projectdiscovery/cvemap";
-    changelog = "https://github.com/projectdiscovery/cvemap/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "cvemap";
-  };
-}
diff --git a/pkgs/by-name/vu/vulnx/package.nix b/pkgs/by-name/vu/vulnx/package.nix
new file mode 100644
index 000000000000..e4775402aeba
--- /dev/null
+++ b/pkgs/by-name/vu/vulnx/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "vulnx";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "projectdiscovery";
+    repo = "cvemap";
+    tag = "v${version}";
+    hash = "sha256-pzCLzSsAaoiRrTBENnmyqaSyDnHQdDAcTNyaxpc7mt4=";
+  };
+
+  vendorHash = "sha256-4GW1mgwOXbdiDmQoN1yxVOJC8mXpqkKliabWZzvOff4=";
+
+  subPackages = [
+    "cmd/cvemap/"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool to work with CVEs";
+    longDescription = "Modern CLI for exploring vulnerability data with powerful search, filtering, and analysis capabilities.";
+    homepage = "https://github.com/projectdiscovery/cvemap";
+    changelog = "https://github.com/projectdiscovery/cvemap/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "vulnx";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fc47f1566450..e712a77e9d50 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -468,6 +468,7 @@ mapAliases {
   cudaPackages_12_5 = throw "CUDA 12.5 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2025-08-08
   cups-kyodialog3 = throw "'cups-kyodialog3' has been renamed to/replaced by 'cups-kyodialog'"; # Converted to throw 2025-10-27
   curlHTTP3 = lib.warnOnInstantiate "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
+  cvemap = vulnx; # Added 2025-10-29
   cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   dale = throw "dale has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   daq = throw "'daq' has been removed as it is unmaintained and broken. Snort2 has also been removed, which depended on this"; # Added 2025-05-21
