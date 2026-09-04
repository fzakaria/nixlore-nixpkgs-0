From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] psst: fix passthru.updateScript
Date: Fri, 04 Sep 2026 20:00:52 +0000
Message-ID: <559990.patch.3bf51dc61640@nixpkgs.nixlore.dev>
In-Reply-To: <559990@nixpkgs.nixlore.dev>
References: <559990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559990/commits/3bf51dc616403a4d4b82adbc49ec65d8cadf86f6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index cb051dd9c29a..500e1bd513a7 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -76,7 +76,12 @@ rustPlatform.buildRustPackage {
     install -Dm644 ${desktopItem}/share/applications/* -t $out/share/applications
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
 
   meta = {
     description = "Spotify client with native GUI written in Rust, without Electron";
