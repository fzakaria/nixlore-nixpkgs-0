From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfyaml: fix broken pkg-config Libs on darwin
Date: Tue, 12 May 2026 09:55:40 +0000
Message-ID: <519320.patch.2c3b4540a4ad@nixpkgs.nixlore.dev>
In-Reply-To: <519320@nixpkgs.nixlore.dev>
References: <519320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519320/commits/2c3b4540a4ad32434a122ce26299cabbc6c5c681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfyaml/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
index ebbaae3748d8..d2bf2d6c931c 100644
--- a/pkgs/by-name/li/libfyaml/package.nix
+++ b/pkgs/by-name/li/libfyaml/package.nix
@@ -45,6 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--disable-network" ];
 
+  # configure.ac leaks "none required" into the .pc Libs line on platforms
+  # Fixed upstream after 0.9.6: https://github.com/pantoniou/libfyaml/pull/275
+  # Not using the initial upstream patch directly because the first patch version was broken.
+  postConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace libfyaml.pc --replace-fail "none required" ""
+  '';
+
   doCheck = true;
 
   preCheck = ''
