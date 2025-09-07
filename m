From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cp2k: split outputs, out -> out, dev
Date: Sun, 07 Sep 2025 19:16:33 +0000
Message-ID: <441016.patch.d8ca7d26d34c@nixpkgs.nixlore.dev>
In-Reply-To: <441016@nixpkgs.nixlore.dev>
References: <441016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441016/commits/d8ca7d26d34c398b681eeb2a7569b3e906f60cf6
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index 91260843c442..dec5d5510ff1 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -249,6 +249,11 @@ stdenv.mkDerivation rec {
     inherit mpi;
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   postInstall = ''
     mkdir -p $out/share/cp2k
     cp -r ../data/* $out/share/cp2k
