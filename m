From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapid-photo-downloader: fix desktop file
Date: Fri, 09 Oct 2026 17:42:09 +0000
Message-ID: <572198.patch.d51ef43c82b1@nixpkgs.nixlore.dev>
In-Reply-To: <572198@nixpkgs.nixlore.dev>
References: <572198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572198/commits/d51ef43c82b1ca31428dc1e8907028c58c8ef224
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapid-photo-downloader/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index af05574a9cd5..dc99ad510383 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -116,6 +116,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
