From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapid-photo-downloader: fix desktop file
Date: Sat, 10 Oct 2026 22:41:08 +0000
Message-ID: <572631.patch.5408aa2ef210@nixpkgs.nixlore.dev>
In-Reply-To: <572631@nixpkgs.nixlore.dev>
References: <572631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572631/commits/5408aa2ef2107f33a9afad79b12d14f4103744ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d51ef43c82b1ca31428dc1e8907028c58c8ef224)
---
 pkgs/by-name/ra/rapid-photo-downloader/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index e676aeba5b12..9f04b6e8eade 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -118,6 +118,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     )
   '';
 
+  postInstall = ''
+    # Move man pages and desktop files to the correct place
+    mv $out/${python3Packages.python.sitePackages}/man $out/man
+    mv $out/${python3Packages.python.sitePackages}/share $out/share
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
   };
