From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcat: migrate package variant to by-name
Date: Sat, 07 Nov 2026 15:03:25 +0000
Message-ID: <584528.patch.b64a45ff6c83@nixpkgs.nixlore.dev>
In-Reply-To: <584528@nixpkgs.nixlore.dev>
References: <584528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584528/commits/b64a45ff6c833c6d31fd9810854299821256cca5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcat/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix    |  7 -------
 2 files changed, 10 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/ne/netcat/package.nix

diff --git a/pkgs/by-name/ne/netcat/package.nix b/pkgs/by-name/ne/netcat/package.nix
new file mode 100644
index 000000000000..0e4cc957d0d1
--- /dev/null
+++ b/pkgs/by-name/ne/netcat/package.nix
@@ -0,0 +1,10 @@
+{
+  libressl,
+}:
+
+libressl.nc.overrideAttrs {
+  meta = {
+    description = "Utility which reads and writes data across network connections — LibreSSL implementation";
+    mainProgram = "nc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e60df8eefe47..4c7b1ec418b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2401,13 +2401,6 @@ with pkgs;
     withDpi = false;
   };
 
-  netcat = libressl.nc.overrideAttrs (old: {
-    meta = old.meta // {
-      description = "Utility which reads and writes data across network connections — LibreSSL implementation";
-      mainProgram = "nc";
-    };
-  });
-
   libnma-gtk4 = libnma.override { withGtk4 = true; };
 
   inherit (callPackages ../servers/nextcloud { })
