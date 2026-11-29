From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libxcrypt: migrate override wrapper to by-name
Date: Sun, 29 Nov 2026 17:04:51 +0000
Message-ID: <595130.patch.985e70c27412@nixpkgs.nixlore.dev>
In-Reply-To: <595130@nixpkgs.nixlore.dev>
References: <595130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595130/commits/985e70c274125786e8bab4b7669d51149b8fdcfe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcrypt-legacy/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix              | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/libxcrypt-legacy/package.nix

diff --git a/pkgs/by-name/li/libxcrypt-legacy/package.nix b/pkgs/by-name/li/libxcrypt-legacy/package.nix
new file mode 100644
index 000000000000..19350067a3e9
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt-legacy/package.nix
@@ -0,0 +1,7 @@
+{
+  libxcrypt,
+}:
+
+libxcrypt.override {
+  enableHashes = "all";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06fa3da0a926..85c62f025517 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5630,8 +5630,6 @@ with pkgs;
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
 
-  libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
-
   libxkbcommon = libxkbcommon_8;
 
   inherit (callPackage ../development/libraries/libxml2 { })
