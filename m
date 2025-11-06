From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] username-anarchy: fix format-plugins.rb
Date: Thu, 06 Nov 2025 14:01:34 +0000
Message-ID: <459153.patch.ecb63cbcf897@nixpkgs.nixlore.dev>
In-Reply-To: <459153@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153/commits/ecb63cbcf897f32de1290f52ac33ec22cc7893e3
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/username-anarchy/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
index 1ce5ab023df4..c93d50c6c04d 100644
--- a/pkgs/by-name/us/username-anarchy/package.nix
+++ b/pkgs/by-name/us/username-anarchy/package.nix
@@ -24,7 +24,12 @@ stdenv.mkDerivation {
     install -Dm 555 username-anarchy $out/bin/
   '';
 
-  meta = {
+  postPatch = ''
+    # Add shebang line to make the script executable
+      sed -i -e '1i#!/usr/bin/env ruby' format-plugins.rb
+  '';
+
+  meta = with lib; {
     homepage = "https://github.com/urbanadventurer/username-anarchy/";
     description = "Username generator tool for penetration testing";
     license = lib.licenses.mit;
