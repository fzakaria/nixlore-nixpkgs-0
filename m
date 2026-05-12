From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixbox: init at 0.1.0
Date: Tue, 12 May 2026 10:15:27 +0000
Message-ID: <519327.patch.d2da8ec9606c@nixpkgs.nixlore.dev>
In-Reply-To: <519327@nixpkgs.nixlore.dev>
References: <519327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519327/commits/d2da8ec9606c440170e7b5fd4cbd63b209b385a4
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++++
 pkgs/by-name/ni/nixbox/package.nix | 22 ++++++++++++++++++++++
 2 files changed, 28 insertions(+)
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
index 000000000000..ad73cb60064e
--- /dev/null
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -0,0 +1,22 @@
+{ lib, rustPlatform, fetchCrate }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixbox";
+  version = "0.1.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-+xOoEV4wUxLmeHZd7W32sVAMu6cCP4/NlSHAURkeCOM=";
+  };
+
+  cargoHash = "sha256-3YJ56WxmTSNSSe8KhX0SLhMt1MXyDa1XAgUsyHHbLtI=";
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
