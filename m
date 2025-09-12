From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mctc-lib: fix openmp cores in checkPhase
Date: Fri, 12 Sep 2025 18:48:30 +0000
Message-ID: <442441.patch.4e9ab6a85f4a@nixpkgs.nixlore.dev>
In-Reply-To: <442441@nixpkgs.nixlore.dev>
References: <442441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442441/commits/4e9ab6a85f4a6120bd49163a9caae21e41b6a7f4
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mctc-lib/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mc/mctc-lib/package.nix b/pkgs/by-name/mc/mctc-lib/package.nix
index 41a09bf7261e..6883ac8a7e6a 100644
--- a/pkgs/by-name/mc/mctc-lib/package.nix
+++ b/pkgs/by-name/mc/mctc-lib/package.nix
@@ -61,6 +61,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  preCheck = ''
+    export OMP_NUM_THREADS=2
+  '';
+
   postPatch = ''
     patchShebangs --build config/install-mod.py
   '';
