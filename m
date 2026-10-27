From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.142.0 -> 1.143.1
Date: Tue, 27 Oct 2026 18:22:08 +0000
Message-ID: <579744.patch.18f32218f06d@nixpkgs.nixlore.dev>
In-Reply-To: <579744@nixpkgs.nixlore.dev>
References: <579744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579744/commits/18f32218f06d1a43d468ac907138a2563d9cfd8a
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index dd8f8648142f..ad5547ccdea0 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -34,16 +34,16 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-/MHMtDVoWtzHSCh7veUkWJVp3u22tK1VYAcVg8vgCuA=";
-      aarch64-linux = "sha256-y0zlGDopsaE662QJ1UMMiW+jWq0hCXvh+HT7tM8efmI=";
-      aarch64-darwin = "sha256-CZ01FP2jCIIqFQ1l6jbUxL/FZe4bf7xaP/+XcA969Ag=";
-      armv7l-linux = "sha256-Ky+eVPWMB35TpA0E8dK+QiwBYgrikydmYSSUeaGpfQs=";
+      x86_64-linux = "sha256-SPZYBS5U4CChwb57N6wPmuOfB+jM2oBcY/BTz9pysr4=";
+      aarch64-linux = "sha256-6EvyDREv23PCm4WzF7pQ1aSL6gXAcRUJZpyEZmOenrY=";
+      aarch64-darwin = "sha256-Zc7XAg6ZXCluEhiBsQzXukZjjOvF3eDLkhvILeE813I=";
+      armv7l-linux = "sha256-92pC8FFYCP2uQl5Y3wTerzXYr8vZyJN24NoRu1M+vTs=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.142.0";
+  version = "1.143.1";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -51,7 +51,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "d956e8a6ac5d904486557eea07e1d6bd62a4d36f";
+  rev = "e646868227c3e3a9e3f24277c8c7220be42c0be7";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -84,7 +84,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-eXnFmphXlEFwfNur3D/h3eBgLaU4PsURnVF8hQgwLUw=";
+      hash = "sha256-XMkR8Ax/12Kvofl4SF2WBM6sWYTyteZgfZgQkviUMmo=";
     };
     stdenv = stdenvNoCC;
   };
