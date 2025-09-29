From: "Juan Lago" <juan@leadsupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added humanshell package
Date: Mon, 29 Sep 2025 13:01:14 +0000
Message-ID: <447172.patch.e4dec33e221d@nixpkgs.nixlore.dev>
In-Reply-To: <447172@nixpkgs.nixlore.dev>
References: <447172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447172/commits/e4dec33e221d810e2b058f546ff5e3d10659fa34
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/humanshell/package.nix | 34 --------------------------
 pkgs/by-name/hu/humanshell/package.nix | 34 ++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/hs/humanshell/package.nix
 create mode 100644 pkgs/by-name/hu/humanshell/package.nix

diff --git a/pkgs/by-name/hs/humanshell/package.nix b/pkgs/by-name/hs/humanshell/package.nix
deleted file mode 100644
index 64fa93a8b503..000000000000
--- a/pkgs/by-name/hs/humanshell/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "humanshell";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "juanparati";
-    repo = "humanshell";
-    rev = "v${version}";
-    sha256 = "sha256-u2aCZVfh5ag6/AN6x9ewVxl21f9UwJ6rudtwK9VRQ4c=";
-  };
-
-  cargoHash = "sha256-4oyP8oXscmbiZRAK22RwZ5k6vgrCSWAq58SVf3m9zzg=";
-
-  meta = with lib; {
-    description = "Translate human expressions into shell expressions";
-    homepage = "https://github.com/juanparati/humanshell";
-    license = with licenses; [
-      mit
-    ];
-    maintainers = [ maintainers.juanparati ];
-    platforms = platforms.unix;
-    longDescription = ''
-      A command-line tool that translates human expressions into shell commands
-      using the Anthropic API and Open AI API.
-    '';
-    mainProgram = "hs";
-  };
-}
diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
new file mode 100644
index 000000000000..64fa93a8b503
--- /dev/null
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "humanshell";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "juanparati";
+    repo = "humanshell";
+    rev = "v${version}";
+    sha256 = "sha256-u2aCZVfh5ag6/AN6x9ewVxl21f9UwJ6rudtwK9VRQ4c=";
+  };
+
+  cargoHash = "sha256-4oyP8oXscmbiZRAK22RwZ5k6vgrCSWAq58SVf3m9zzg=";
+
+  meta = with lib; {
+    description = "Translate human expressions into shell expressions";
+    homepage = "https://github.com/juanparati/humanshell";
+    license = with licenses; [
+      mit
+    ];
+    maintainers = [ maintainers.juanparati ];
+    platforms = platforms.unix;
+    longDescription = ''
+      A command-line tool that translates human expressions into shell commands
+      using the Anthropic API and Open AI API.
+    '';
+    mainProgram = "hs";
+  };
+}
