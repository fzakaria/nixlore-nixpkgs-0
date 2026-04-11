From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazycommit: 1.4.0 -> 1.4.2
Date: Sat, 11 Apr 2026 17:43:56 +0000
Message-ID: <509035.patch.8f9b18302fd5@nixpkgs.nixlore.dev>
In-Reply-To: <509035@nixpkgs.nixlore.dev>
References: <509035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509035/commits/8f9b18302fd51c1e4a12be6848baeb02c3549106
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index bc06056e8de5..1579172bc12f 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -3,20 +3,27 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  stdenv,
+  writableTmpDirAsHomeHook,
 }:
 buildGoModule rec {
   pname = "lazycommit";
-  version = "1.4.0";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "m7medvision";
     repo = "lazycommit";
     tag = "v${version}";
-    hash = "sha256-DD3DXTev8WHNkAYDrPY2PISuA8WwKuK0GCLebpn01Rg=";
+    hash = "sha256-tS5jWucT4/1YRAXySUnElEkjaF2+Bl7O3taSzZf2NF0=";
   };
 
   vendorHash = "sha256-4OPCUWXxsAnzxsqZPHhjvhxQQf5Knm7nGqrdjH4I4YY=";
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  # Error reading config file: open /nix/build/nix-53143-2282724270/.home/.config/.lazycommit.yaml: no such file or directory
+  checkFlags = lib.optional stdenv.hostPlatform.isDarwin "-skip=^TestSetEndpoint_Validation$";
+
   ldflags = [
     "-X main.version=${version}"
     "-X main.buildSource=nix"
