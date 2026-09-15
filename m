From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-lib: Fetch CVE-2026-90781 Patches
Date: Tue, 15 Sep 2026 15:18:59 +0000
Message-ID: <563607.patch.13c3c2c6753b@nixpkgs.nixlore.dev>
In-Reply-To: <563607@nixpkgs.nixlore.dev>
References: <563607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563607/commits/13c3c2c6753b2faa6b3474bf22b694c90b12ee96
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-lib/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 398edd5f40fe..bb5837153ffc 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   alsa-topology-conf,
   alsa-ucm-conf,
   testers,
@@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
     # "libs" field to declare locations for both native and 32bit plugins, in
     # order to support apps with 32bit sound running on x86_64 architecture.
     ./alsa-plugin-conf-multilib.patch
+    (fetchpatch {
+      name = "CVE-2026-90781-numid-overrun.patch";
+      url = "https://github.com/alsa-project/alsa-lib/commit/1e27d63ef6d1dcf7d1f1a1e1eca3ea779e7de377.patch";
+      hash = "sha256-RKccQvYL7KvkUBmbYM8Cyw3Noiqoy3HXHlhmWAI36mk=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-90781.patch";
+      url = "https://github.com/alsa-project/alsa-lib/commit/f84cd4ced7b36fddb8e4ee24404cf7c091d27020.patch";
+      hash = "sha256-j6PDznimtrHO/phRJ9p3aKrjG85BRpuDOhdhhATJqe8=";
+    })
   ];
 
   enableParallelBuilding = true;
