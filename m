From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix build on darwin
Date: Tue, 02 Dec 2025 16:29:25 +0000
Message-ID: <467197.patch.275411d99d12@nixpkgs.nixlore.dev>
In-Reply-To: <467197@nixpkgs.nixlore.dev>
References: <467197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467197/commits/275411d99d123478fad2c77b916cf7c886f41d38
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app dir is a GUI app for macOS and Windows that was added, it
doesn’t build, so simply omit it (Homebrew does the same, FWIW).

Two test files are failing due to an inability to initialize Metal
(presumably due to sandboxing), so disable them.
---
 pkgs/by-name/ol/ollama/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index b8157801d5de..c4a8dc078012 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -187,6 +187,12 @@ goBuild (finalAttrs: {
   postPatch = ''
     substituteInPlace version/version.go \
       --replace-fail 0.0.0 '${finalAttrs.version}'
+    rm -r app
+  ''
+  # disable tests that fail in sandbox due to Metal init failure
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm ml/backend/ggml/ggml_test.go
+    rm ml/nn/pooling/pooling_test.go
   '';
 
   overrideModAttrs = (
