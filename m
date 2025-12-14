From: "Julien DAUPHANT (DINUM)" <julien.dauphant@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g3proxy: fix cargo build flags to restore g3proxy tools
Date: Sun, 14 Dec 2025 22:28:07 +0000
Message-ID: <470861.patch.7ec11bbe97e7@nixpkgs.nixlore.dev>
In-Reply-To: <470861@nixpkgs.nixlore.dev>
References: <470861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470861/commits/7ec11bbe97e7167ce0cd036a81dd204bda7327c9
X-GitHub-Login: jdauphant-dinum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
