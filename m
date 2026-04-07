From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabridgectl: patch to fix 'yabridgectl set'
Date: Tue, 07 Apr 2026 18:46:58 +0000
Message-ID: <507687.patch.62eb6fd79d0a@nixpkgs.nixlore.dev>
In-Reply-To: <507687@nixpkgs.nixlore.dev>
References: <507687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507687/commits/62eb6fd79d0a26986cdaea6cdd7338b703f3ef61
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yabridgectl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
index 00ec166df7df..8c4270acf502 100644
--- a/pkgs/by-name/ya/yabridgectl/package.nix
+++ b/pkgs/by-name/ya/yabridgectl/package.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   lib,
   rustPlatform,
   yabridge,
@@ -21,6 +22,11 @@ rustPlatform.buildRustPackage {
 
     # Dependencies are hardcoded in yabridge, so the check is unnecessary and likely incorrect
     ./remove-dependency-verification.patch
+
+    (fetchpatch {
+      url = "https://github.com/robbert-vdh/yabridge/commit/5151f1c447ba5d0f96d4f27931a0a6582cbf511f.patch";
+      sha256 = "sha256-hn4biAxcWewSkx2PlQKWCJWJJ1cJ3KBcRAsL3WRd8hE=";
+    })
   ];
 
   patchFlags = [ "-p3" ];
