From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ophcrack: fix darwin build
Date: Sun, 03 May 2026 17:51:08 +0000
Message-ID: <516172.patch.a689c61315d4@nixpkgs.nixlore.dev>
In-Reply-To: <516172@nixpkgs.nixlore.dev>
References: <516172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516172/commits/a689c61315d45ec7f7785503dd3a8e6602323741
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index 4a6c6b79ccd6..31b341415cc0 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
       [ "--disable-gui" ]
   );
 
+  installPhase = lib.optional (stdenv.hostPlatform.isDarwin && enableGui) ''
+    mkdir -p $out/Applications
+    cp -R src/ophcrack.app $out/Applications/ophcrack.app
+  '';
+
   meta = {
     description = "Free Windows password cracker based on rainbow tables";
     homepage = "https://ophcrack.sourceforge.io";
