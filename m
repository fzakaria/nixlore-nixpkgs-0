From: "ui-1" <134524800+ui-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.fish-scripting: init at 0-unstable-2024-09-19
Date: Wed, 22 Apr 2026 18:33:29 +0000
Message-ID: <512482.patch.4382d5e7777a@nixpkgs.nixlore.dev>
In-Reply-To: <512482@nixpkgs.nixlore.dev>
References: <512482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512482/commits/4382d5e7777a64476d33741683d82047f79b9804
X-GitHub-Login: ui-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix        |  2 ++
 pkgs/shells/fish/plugins/fish-scripting.nix | 23 +++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/fish-scripting.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 0620be997416..222f9d59e3e4 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -38,6 +38,8 @@ lib.makeScope newScope (
 
     fish-bd = callPackage ./fish-bd.nix { };
 
+    fish-scripting = callPackage ./fish-scripting.nix { };
+
     # Fishtape 2.x and 3.x aren't compatible,
     # but both versions are used in the tests of different other plugins.
     fishtape = callPackage ./fishtape.nix { };
diff --git a/pkgs/shells/fish/plugins/fish-scripting.nix b/pkgs/shells/fish/plugins/fish-scripting.nix
new file mode 100644
index 000000000000..252df131e794
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fish-scripting.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "fish-scripting";
+  version = "0-unstable-2024-09-19";
+
+  src = fetchFromGitHub {
+    owner = "lewisacidic";
+    repo = "fish-scripting";
+    rev = "4da565fde4ea4b9159a64768181269e26398a283";
+    hash = "sha256-4HGQW05+Y/2Psb1Iw+3N6MaNurpbkQrSK66W+5wGQbQ=";
+  };
+
+  meta = {
+    description = "Fish abbreviations for some scripting commands";
+    homepage = "https://github.com/lewisacidic/fish-scripting";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ui-1 ];
+  };
+}
