From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-notify_push: add missing system libs
Date: Thu, 05 Nov 2026 20:14:50 +0000
Message-ID: <583769.patch.4643f1fcece9@nixpkgs.nixlore.dev>
In-Reply-To: <583769@nixpkgs.nixlore.dev>
References: <583769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583769/commits/4643f1fcece993cc6b63666ffd9a69b214df0f56
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-notify_push/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-notify_push/package.nix b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
index 87fa00f63d4d..48ce67865531 100644
--- a/pkgs/by-name/ne/nextcloud-notify_push/package.nix
+++ b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
@@ -3,6 +3,9 @@
   fetchFromGitHub,
   nixosTests,
   rustPlatform,
+  pkg-config,
+  aws-lc,
+  sqlite,
   fetchNextcloudApp,
 }:
 
@@ -24,6 +27,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-skKOCJBtpvtdc594eOxbvSIl+SucaH0jl1gFv9kfvNA=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
   passthru = rec {
     app = fetchNextcloudApp {
       appName = "notify_push";
