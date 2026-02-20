From: "Julien DAUPHANT (DINUM)" <julien.dauphant@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g3proxy: fix cargo build flags to restore g3proxy tools
Date: Fri, 20 Feb 2026 12:20:42 +0000
Message-ID: <492442.patch.b131419abbd6@nixpkgs.nixlore.dev>
In-Reply-To: <492442@nixpkgs.nixlore.dev>
References: <492442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492442/commits/b131419abbd6e47e0a4330ad5e24b7c0172a43f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ec11bbe97e7167ce0cd036a81dd204bda7327c9)
---
 pkgs/by-name/g3/g3proxy/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/g3/g3proxy/package.nix b/pkgs/by-name/g3/g3proxy/package.nix
index c776135ffe49..0f1176e02b27 100644
--- a/pkgs/by-name/g3/g3proxy/package.nix
+++ b/pkgs/by-name/g3/g3proxy/package.nix
@@ -28,6 +28,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "-p"
     "g3proxy"
+    "-p"
+    "g3proxy-ctl"
+    "-p"
+    "g3proxy-lua"
+    "-p"
+    "g3proxy-ftp"
+    "-p"
+    "g3mkcert"
+    "-p"
+    "g3fcgen"
+    "-p"
+    "g3iploc"
+    "-p"
+    "g3statsd"
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
