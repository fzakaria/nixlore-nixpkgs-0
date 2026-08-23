From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "fasd: drop"
Date: Sun, 23 Aug 2026 17:05:51 +0000
Message-ID: <555799.patch.260ee77b99fa@nixpkgs.nixlore.dev>
In-Reply-To: <555799@nixpkgs.nixlore.dev>
References: <555799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555799/commits/260ee77b99fadd9822e4e4707be4d5571a496a77
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2b74aa5ffdd9e43a2659eb0e8ece39d3e08b0708.
---
 pkgs/by-name/fa/fasd/package.nix | 39 ++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix       |  1 -
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fa/fasd/package.nix

diff --git a/pkgs/by-name/fa/fasd/package.nix b/pkgs/by-name/fa/fasd/package.nix
new file mode 100644
index 000000000000..e11cf4f11ea3
--- /dev/null
+++ b/pkgs/by-name/fa/fasd/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "fasd";
+  version = "unstable-2016-08-11";
+
+  src = fetchFromGitHub {
+    owner = "clvv";
+    repo = "fasd";
+    rev = "90b531a5daaa545c74c7d98974b54cbdb92659fc";
+    sha256 = "0i22qmhq3indpvwbxz7c472rdyp8grag55x7iyjz8gmyn8gxjc11";
+  };
+
+  installPhase = ''
+    PREFIX=$out make install
+  '';
+
+  meta = {
+    homepage = "https://github.com/clvv/fasd";
+    description = "Quick command-line access to files and directories for POSIX shells";
+    license = lib.licenses.mit;
+
+    longDescription = ''
+      Fasd is a command-line productivity booster.
+      Fasd offers quick access to files and directories for POSIX shells. It is
+      inspired by tools like autojump, z and v. Fasd keeps track of files and
+      directories you have accessed, so that you can quickly reference them in the
+      command line.
+    '';
+
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    mainProgram = "fasd";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7f30ac97f295..745dbe082e29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -826,7 +826,6 @@ mapAliases {
   falcon = throw "'falcon' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-16
   fancontrol-gui = throw "'fancontrol-gui' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   fancy-motd = throw "'fancy-motd' has been removed because upstream archived the project in September 2025."; # Added 2026-09-02
-  fasd = throw "'fasd' has been removed because it was archived upstream"; # Added 2026-08-15
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
