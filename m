From: "elysia" <138299204+NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] untcc: enable structured attributes
Date: Sun, 29 Nov 2026 10:47:51 +0000
Message-ID: <594976.patch.c79a3e574f83@nixpkgs.nixlore.dev>
In-Reply-To: <594976@nixpkgs.nixlore.dev>
References: <594976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594976/commits/c79a3e574f8391ae77860b0c6a62a23a179635f9
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/un/untcc/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/untcc/package.nix b/pkgs/by-name/un/untcc/package.nix
index f6182e6519a9..1bbdf5a0f086 100644
--- a/pkgs/by-name/un/untcc/package.nix
+++ b/pkgs/by-name/un/untcc/package.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tWXGyfmjgL3Oin93gOtlVHPr7YN0n5bQgc8UKvMw3qM=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
   dontConfigure = true;
 
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 untcc $out/bin/untcc
+    install -Dm755 untcc "''${outputs[out]}/bin/untcc"
     runHook postInstall
   '';
 
