From: "gamebeaker" <play4freenew@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add nix-update-script
Date: Sun, 27 Sep 2026 11:56:02 +0000
Message-ID: <567459.patch.29bb6e29ed6c@nixpkgs.nixlore.dev>
In-Reply-To: <567459@nixpkgs.nixlore.dev>
References: <567459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567459/commits/29bb6e29ed6c26d6da0e45eada1a02ef256a9c6b
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index a3bf0dd16f7d..91f049e6ce59 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -153,6 +153,8 @@ maven.buildMavenPackage rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Media management tool";
     homepage = "https://www.tinymediamanager.org/";
