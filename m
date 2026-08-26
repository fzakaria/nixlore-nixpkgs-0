From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixbox: init at 0.2.0
Date: Wed, 26 Aug 2026 08:25:13 +0000
Message-ID: <556671.patch.2653ada32346@nixpkgs.nixlore.dev>
In-Reply-To: <556671@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671/commits/2653ada323465fe3743d74848b80aea655267505
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++++
 pkgs/by-name/ni/nixbox/package.nix | 28 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixbox/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e12985a6319..3776e13dc976 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22702,6 +22702,12 @@
     githubId = 314564;
     name = "Ryan Lahfa";
   };
+  rajveer = {
+    email = "therajveersingh@icloud.com";
+    github = "SINGH-RAJVEER";
+    githubId = 168363474;
+    name = "Rajveer Singh";
+  };
   rake5k = {
     email = "christian@harke.ch";
     github = "rake5k";
diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
new file mode 100644
index 000000000000..3c8668193e98
--- /dev/null
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixbox";
+  version = "0.2.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-GrcVSok45XEv2JQikwoD/hJUW0pNuPW/DwxsacqKRYE=";
+  };
+
+  cargoHash = "sha256-Ez40fonsSpXCddKAl3l24psmFJYXzp4BLkOJ8e656Vw=";
+
+  __structuredAttrs = true;
+
+  meta = with lib; {
+    description = "TUI package manager for NixOS that wires selections into your flake + home-manager config";
+    homepage = "https://github.com/SINGH-RAJVEER/nix-box";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rajveer ];
+    mainProgram = "nixbox";
+    platforms = platforms.linux;
+  };
+}
