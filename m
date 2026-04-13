From: "preArcMed821" <228732420+preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wlctl: init at 0.1.5
Date: Mon, 13 Apr 2026 12:03:55 +0000
Message-ID: <509543.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
In-Reply-To: <509543@nixpkgs.nixlore.dev>
References: <509543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509543/commits/44fa3d50ab375fd8f5070f61c544d4252475b579
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  5 ++---
 pkgs/by-name/wl/wlctl/package.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/wl/wlctl/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6b333b84aec2..620a50d1b662 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21703,12 +21703,11 @@
     keys = [ { fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E"; } ];
   };
   preArcMed821 = {
-    email = "228732420+preArcMed821@users.noreply.github.com";
     github = "preArcMed821";
     githubId = 228732420;
     name = "preArcMed821";
-    keys = [ { fingrerprint = "0FF1 4046 5246 E4FB 6C5D  0302 8454 3F17 ADB9 6273"; }];
-  }
+    keys = [ { fingerprint = "0FF1 4046 5246 E4FB 6C5D  0302 8454 3F17 ADB9 6273"; } ];
+  };
   preisschild = {
     email = "florian@florianstroeger.com";
     github = "Preisschild";
diff --git a/pkgs/by-name/wl/wlctl/package.nix b/pkgs/by-name/wl/wlctl/package.nix
new file mode 100644
index 000000000000..a7b6a4f15ab3
--- /dev/null
+++ b/pkgs/by-name/wl/wlctl/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wlctl";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "aashish-thapa";
+    repo = "wlctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-omeRIERhax7lmBYcjKm2Vp32yTKvnkOEAgMhRL4/uUY=";
+  };
+
+  cargoHash = "sha256-8LTC5fRdwyXZD8EUz2gR0GTaZuldUTYF/WgAfpMsguM=";
+
+  meta = {
+    description = "TUI for managing WiFi using NetworkManager (fork of Impala)";
+    homepage = "https://github.com/aashish-thapa/wlctl";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      preArcMed821
+    ];
+    mainProgram = "wlctl";
+  };
+})
