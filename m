From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdisplay-info_0_3: init at 0.3.0
Date: Sun, 26 Jul 2026 16:48:47 +0000
Message-ID: <546004.patch.938d5365ad2f@nixpkgs.nixlore.dev>
In-Reply-To: <546004@nixpkgs.nixlore.dev>
References: <546004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546004/commits/938d5365ad2f35b4655cc91c60645d279fb84379
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this version was lost in upgrading libdisplay-info to 0.4.0, and causes
build failures in downstreams (particularly those still using
libdisplay-info-rs) that do not yet have support.
---
 pkgs/by-name/li/libdisplay-info/0.3.nix | 4 ++++
 pkgs/top-level/all-packages.nix         | 1 +
 2 files changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/li/libdisplay-info/0.3.nix

diff --git a/pkgs/by-name/li/libdisplay-info/0.3.nix b/pkgs/by-name/li/libdisplay-info/0.3.nix
new file mode 100644
index 000000000000..8ea9e2eab1b8
--- /dev/null
+++ b/pkgs/by-name/li/libdisplay-info/0.3.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "0.3.0";
+  hash = "sha256-nXf2KGovNKvcchlHlzKBkAOeySMJXgxMpbi5z9gLrdc=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afa90828185e..077d1de0be29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5992,6 +5992,7 @@ with pkgs;
   libdbusmenu-gtk3 = libdbusmenu.override { gtkVersion = "3"; };
 
   libdisplay-info_0_2 = callPackage ../by-name/li/libdisplay-info/0.2.nix { };
+  libdisplay-info_0_3 = callPackage ../by-name/li/libdisplay-info/0.3.nix { };
 
   dwarfdump = libdwarf.bin;
 
