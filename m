From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: set __structuredAttrs and strictDeps to satisfy CI
Date: Fri, 11 Sep 2026 22:39:29 +0000
Message-ID: <562414.patch.940121ae980f@nixpkgs.nixlore.dev>
In-Reply-To: <562414@nixpkgs.nixlore.dev>
References: <562414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562414/commits/940121ae980f2b2216bbb11a8f848276b99a8293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 28399b8031c6..98b4b06abd80 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -147,6 +147,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-buHRph9oISR2snEIwm2l9EncCbYm1C+CeboNwuCPqFg=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   depsBuildBuild = [
     buildPackages.stdenv.cc
   ]
