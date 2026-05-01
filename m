From: "Sanskar" <87264485+sanskar-0day@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distroshelf: 1.0.15 -> 1.4.8
Date: Fri, 01 May 2026 02:00:38 +0000
Message-ID: <515271.patch.112e7742ee23@nixpkgs.nixlore.dev>
In-Reply-To: <515271@nixpkgs.nixlore.dev>
References: <515271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515271/commits/112e7742ee239adde09d8fc1cc6489b10d2468a3
X-GitHub-Login: sanskar-0day
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distroshelf/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/distroshelf/package.nix b/pkgs/by-name/di/distroshelf/package.nix
index 24b00d5daacf..683bd78a4395 100644
--- a/pkgs/by-name/di/distroshelf/package.nix
+++ b/pkgs/by-name/di/distroshelf/package.nix
@@ -12,23 +12,25 @@
   pkg-config,
   glib,
   libadwaita,
+  libxml2,
+  vte-gtk4,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "distroshelf";
-  version = "1.0.15";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner = "ranfdev";
     repo = "DistroShelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4rNdp0g/QaiLnKGC4baYAq29dxluyZ+9TgeBlqidRp0=";
+    hash = "sha256-3O+KsOZzwH8E2rDSEgiVZK64B2wK1U/uDJ2z37NtJCg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5luI46rSgB+N0OKQzSopEhCCEnwAhMabRit9MtsSSVA=";
+    hash = "sha256-lNKWcpdIr1tm2m50B9uOqFQvhndAEM5ADmmPBPb8sj4=";
   };
 
   nativeBuildInputs = [
@@ -40,11 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     desktop-file-utils
     pkg-config
+    libxml2
   ];
 
   buildInputs = [
     glib
     libadwaita
+    vte-gtk4
   ];
 
   passthru.updateScript = nix-update-script { };
