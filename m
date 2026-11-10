From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollaya: fix build with system aws-lc
Date: Tue, 10 Nov 2026 20:50:28 +0000
Message-ID: <586387.patch.ea078841ccdb@nixpkgs.nixlore.dev>
In-Reply-To: <586387@nixpkgs.nixlore.dev>
References: <586387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586387/commits/ea078841ccdb7a31d99919e5f64a691c022ccaf6
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollaya/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollaya/package.nix b/pkgs/by-name/ol/ollaya/package.nix
index 420e73dd40e3..4b34ee2cdf2c 100644
--- a/pkgs/by-name/ol/ollaya/package.nix
+++ b/pkgs/by-name/ol/ollaya/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   cacert,
+  pkg-config,
+  aws-lc,
   onnxruntime,
   llama-cpp,
   versionCheckHook,
@@ -22,7 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-6NMXfwsWg3mo8TH+9fgEhgKbu22/3QbaGjiMBQYZlxE=";
 
-  buildInputs = [ onnxruntime ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    onnxruntime
+  ];
 
   __structuredAttrs = true;
 
