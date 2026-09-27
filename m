From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-tools: use nextest
Date: Sun, 27 Sep 2026 12:15:47 +0000
Message-ID: <567465.patch.7c6ef8366cd4@nixpkgs.nixlore.dev>
In-Reply-To: <567465@nixpkgs.nixlore.dev>
References: <567465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567465/commits/7c6ef8366cd4b5d8714d3065b24ca660d1ce6ed9
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has a lot of tests in a lot of different crates that run very quickly.
---
 pkgs/by-name/wa/wasm-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index b676b093dd8e..0711fc9470f4 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "wit-dylib"
   ];
 
+  useNextest = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
