From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ockam: fix build with system sqlite
Date: Tue, 17 Nov 2026 11:22:07 +0000
Message-ID: <589468.patch.8135ca3168d1@nixpkgs.nixlore.dev>
In-Reply-To: <589468@nixpkgs.nixlore.dev>
References: <589468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589468/commits/8135ca3168d119c1d97251255cbefa0999c33b31
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oc/ockam/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/oc/ockam/package.nix b/pkgs/by-name/oc/ockam/package.nix
index 872cebb0c414..e60fec4c0699 100644
--- a/pkgs/by-name/oc/ockam/package.nix
+++ b/pkgs/by-name/oc/ockam/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   pkg-config,
   openssl,
+  sqlite,
   dbus,
 }:
 
@@ -23,12 +24,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-hHbMMi4nuTORUPEKEo3OiQg7y12+cXHzUAkh3ApYx5s=";
+
+  # sqlx < 0.8.4 opens in-memory databases without SQLITE_OPEN_URI, so with the
+  # system SQLite every pooled connection gets its own empty database.
+  # https://github.com/launchbadge/sqlx/pull/3289
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/sqlx-sqlite-*/src/connection/establish.rs \
+      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+  '';
+
   nativeBuildInputs = [
     git
     pkg-config
   ];
   buildInputs = [
     openssl
+    sqlite
     dbus
   ];
 
