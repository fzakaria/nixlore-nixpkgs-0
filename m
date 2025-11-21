From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wf-recorder: add update script
Date: Fri, 21 Nov 2025 06:40:24 +0000
Message-ID: <463657.patch.6ffeea987a52@nixpkgs.nixlore.dev>
In-Reply-To: <463657@nixpkgs.nixlore.dev>
References: <463657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463657/commits/6ffeea987a522e7edc04cd8956d4a9275f4db986
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-recorder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wf/wf-recorder/package.nix b/pkgs/by-name/wf/wf-recorder/package.nix
index 365b905c1b50..7fbb71ee8010 100644
--- a/pkgs/by-name/wf/wf-recorder/package.nix
+++ b/pkgs/by-name/wf/wf-recorder/package.nix
@@ -14,6 +14,7 @@
   libpulseaudio,
   pipewire,
   libgbm,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,6 +45,8 @@ stdenv.mkDerivation rec {
     libgbm
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility program for screen recording of wlroots-based compositors";
     inherit (src.meta) homepage;
