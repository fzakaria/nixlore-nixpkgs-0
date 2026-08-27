From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: removed asar unpacking residue files
Date: Thu, 27 Aug 2026 00:20:38 +0000
Message-ID: <556867.patch.9ac553db7398@nixpkgs.nixlore.dev>
In-Reply-To: <556867@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867/commits/9ac553db7398a97cb205c4f1965262934d30c901
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 61a7e73570e6..a958868097d3 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -426,6 +426,9 @@ stdenv.mkDerivation (
         + ''
           ln -rs "$unpacked" "$packed"
         ''
+        + ''
+          rm -rf "resources/app/node_modules.asar.unpacked"
+        ''
       )
       + (
         let
