From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: 0.11.0 -> 0.11.1
Date: Sat, 09 May 2026 05:00:43 +0000
Message-ID: <518267.patch.10367b05a04a@nixpkgs.nixlore.dev>
In-Reply-To: <518267@nixpkgs.nixlore.dev>
References: <518267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518267/commits/10367b05a04adc986578d3f08c904f46e6a38474
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/endless-sky/endless-sky/releases/tag/v0.11.1
---
 pkgs/by-name/en/endless-sky/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 17fdd6fc4410..a33b87f1e4d2 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -16,17 +16,18 @@
   libmad,
   libuuid,
   minizip,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "endless-sky";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "endless-sky";
     repo = "endless-sky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zeLM3n6pm5FxT+GO3dtJwDFKHs8boUuQBShU/PDCeFA=";
+    hash = "sha256-QXLIHAAdpK6lvKv0471KsiB+B06RKUfYoUNYKi8NAlg=";
   };
 
   patches = [
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     minizip
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Sandbox-style space exploration game similar to Elite, Escape Velocity, or Star Control";
     mainProgram = "endless-sky";
