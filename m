From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vicinae: fix use of `/bin/kill` in user systemd file
Date: Mon, 22 Dec 2025 08:56:42 +0000
Message-ID: <473217.patch.60e93c561e11@nixpkgs.nixlore.dev>
In-Reply-To: <473217@nixpkgs.nixlore.dev>
References: <473217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473217/commits/60e93c561e11c5979032f65cc3e41145c7381676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the service would quit with a 203/EXEC error when started
directly

(cherry picked from commit 478d392387f4ffbf0afcaea549ce1026b27bb638)
---
 pkgs/by-name/vi/vicinae/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 1a7de8a6102d..b507b12f8587 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -2,6 +2,7 @@
   abseil-cpp,
   cmake,
   cmark-gfm,
+  coreutils,
   fetchFromGitHub,
   fetchNpmDeps,
   kdePackages,
@@ -92,6 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     }"
   ];
 
+  postFixup = ''
+    substituteInPlace $out/share/systemd/user/vicinae.service \
+      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
