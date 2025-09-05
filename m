From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwebm: fix updateScript
Date: Fri, 05 Sep 2025 12:23:45 +0000
Message-ID: <440411.patch.583601bad4c1@nixpkgs.nixlore.dev>
In-Reply-To: <440411@nixpkgs.nixlore.dev>
References: <440411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440411/commits/583601bad4c1e099999e4a2c549e7f6c62d674ec
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwebm/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libwebm/package.nix b/pkgs/by-name/li/libwebm/package.nix
index ec93af05e410..6a584a58cd50 100644
--- a/pkgs/by-name/li/libwebm/package.nix
+++ b/pkgs/by-name/li/libwebm/package.nix
@@ -37,7 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^libwebm-(.+)$"
+    ];
+  };
 
   meta = {
     description = "WebM file parser";
