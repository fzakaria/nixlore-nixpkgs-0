From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rvvm: Use unstableGitUpdater for updateScript
Date: Sat, 11 Oct 2025 07:08:14 +0000
Message-ID: <450920.patch.f15b920bae66@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920/commits/f15b920bae66a9dc58fbb868adce9c8fe2310a01
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream states that: "NOTE: RVVM nightly builds should be preferred,
this release is for historical reference."

See https://github.com/LekKit/RVVM/releases/tag/v0.6
---
 pkgs/by-name/rv/rvvm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index c511bd2af3a8..1385e18a5cd3 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 
   pkg-config,
 
@@ -45,6 +46,12 @@ stdenv.mkDerivation {
     "PREFIX=$(out)"
   ];
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    # Match tags ending in digit to avoid tags like v0.7-git which are not releases
+    tagFormat = "v*.*[0-9]";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/LekKit/RVVM";
     description = "RISC-V Virtual Machine";
