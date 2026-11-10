From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manga-tui: fix build with system sqlite and zstd
Date: Tue, 10 Nov 2026 15:54:36 +0000
Message-ID: <586199.patch.64fa40cdd130@nixpkgs.nixlore.dev>
In-Reply-To: <586199@nixpkgs.nixlore.dev>
References: <586199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586199/commits/64fa40cdd13027f66af0ebb192825444844a9f51
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-tui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index a9bb47a876c9..3962c83a0208 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -5,6 +5,8 @@
   pkg-config,
   dbus,
   openssl,
+  sqlite,
+  zstd,
   perl,
   cacert,
   nix-update-script,
@@ -30,6 +32,8 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     dbus
     (lib.getDev openssl)
+    sqlite
+    zstd
   ];
 
   checkInputs = [
