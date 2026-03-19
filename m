From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec: enable optional providers by default
Date: Thu, 19 Mar 2026 12:41:18 +0000
Message-ID: <501297.patch.b62e5f29d050@nixpkgs.nixlore.dev>
In-Reply-To: <501297@nixpkgs.nixlore.dev>
References: <501297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501297/commits/b62e5f29d05047f4e48f993f5f840c591736664a
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretspec/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index 1cb5e3c3f93f..7a2aac0bb6b0 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -20,6 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dbus ];
+  buildFeatures = [
+    "vault"
+    "awssm"
+    "gcsm"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
