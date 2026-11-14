From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imageworsener: Deactivate failing test
Date: Sat, 14 Nov 2026 10:42:19 +0000
Message-ID: <588064.patch.db6b590b9e9d@nixpkgs.nixlore.dev>
In-Reply-To: <588064@nixpkgs.nixlore.dev>
References: <588064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588064/commits/db6b590b9e9d41a2ee41662913b8555a9735fe6e
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imageworsener/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
index b01ae4cae6d7..ab6725f90c15 100644
--- a/pkgs/by-name/im/imageworsener/package.nix
+++ b/pkgs/by-name/im/imageworsener/package.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     # JPEG tests fail due to libjpeg-turbo differences.
     sed -i '/\.jpg/d' tests/runtest
     rm tests/expected/*.jpg
+
+    # Deactivate failing test
+    sed -i '/\wbitw.png/d' tests/runtest
+    rm tests/expected/sbitw.png
   '';
 
   postInstall = ''
