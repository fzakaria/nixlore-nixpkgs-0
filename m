From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] mirtk: patch out `FindTBB.cmake` module
Date: Sun, 14 Sep 2025 19:06:07 +0000
Message-ID: <442977.patch.5b43f1225c18@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/5b43f1225c1818baaa0876dfd411e2930a8ee4d6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirtk/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/mirtk/package.nix b/pkgs/by-name/mi/mirtk/package.nix
index 140c350144ad..47b27b5b960e 100644
--- a/pkgs/by-name/mi/mirtk/package.nix
+++ b/pkgs/by-name/mi/mirtk/package.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation {
   # unclear if specific to Nixpkgs
   doCheck = false;
 
+  postPatch = ''
+    # Their old `FindTBB` module conflicts with others.
+    rm CMake/Modules/FindTBB.cmake
+    substituteInPlace CMake/Modules/CMakeLists.txt \
+      --replace-fail '"FindTBB.cmake"' ""
+  '';
+
   postInstall = ''
     install -Dm644 -t "$out/share/bash-completion/completions/mirtk" share/completion/bash/mirtk
   '';
