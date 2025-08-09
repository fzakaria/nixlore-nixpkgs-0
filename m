From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] comet-gog: add dummy-service passthru
Date: Sat, 09 Aug 2025 05:41:28 +0000
Message-ID: <432183.patch.f3e899c89f52@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183/commits/f3e899c89f5204b9f73b60d7266875d48730bf77
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 01870f624414..c0d17cf6e886 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -6,6 +6,10 @@
   rustPlatform,
   fetchFromGitHub,
   buildPackages,
+
+  meson,
+  ninja,
+  pkgsCross,
 }:
 
 let
@@ -45,6 +49,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # TECHNICALLY, we could remove this, but then we'd be using the vendored precompiled protoc binary...
   env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
 
+  passthru.dummy-service = stdenv.mkDerivation {
+    pname = "galaxy-dummy-service";
+    inherit (finalAttrs) version src;
+
+    sourceRoot = "${finalAttrs.src.name}/dummy-service";
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      pkgsCross.mingwW64.buildPackages.gcc
+    ];
+
+    mesonFlags = [
+      "--cross-file meson/x86_64-w64-mingw32.ini"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      install -D GalaxyCommunication.exe -t "$out"/
+      runHook postInstall
+    '';
+  };
+
   meta = {
     changelog = "https://github.com/imLinguin/comet/releases/tag/${finalAttrs.src.tag}";
     description = "Open Source implementation of GOG Galaxy's Communication Service";
