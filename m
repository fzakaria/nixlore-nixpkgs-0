From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails3: 3.0.0-beta.3 -> 3.1.0
Date: Wed, 04 Nov 2026 11:29:34 +0000
Message-ID: <583153.patch.669d15ee768d@nixpkgs.nixlore.dev>
In-Reply-To: <583153@nixpkgs.nixlore.dev>
References: <583153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583153/commits/669d15ee768df50ec950876410f07238c86c4d07
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails3/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
index d7f277e83f42..65725a0b69b9 100644
--- a/pkgs/by-name/wa/wails3/package.nix
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "wails3";
-  version = "3.0.0-beta.3";
+  version = "3.1.0";
 
   __structuredAttrs = true;
 
@@ -17,15 +17,19 @@ buildGoModule (finalAttrs: {
     owner = "wailsapp";
     repo = "wails";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bQIiE2Ah0MnIJUVSHZy8nUK3E6WGjI/qrxMwM+zy+Ww=";
+    hash = "sha256-Eqi2QEOdgjeJXYRtFJSYgqovDXn8PFoF5QExwhFg/+8=";
   };
 
   sourceRoot = "source/v3";
 
-  vendorHash = "sha256-evBFmY8hyd0PqUbcoigZ/6h/j3k8pGJSqry45z6L/1k=";
+  vendorHash = "sha256-VmWjstXfAcbNf/3XpP6pUPbq5K3EApSCANFVzKsruVE=";
 
   subPackages = [ "cmd/wails3" ];
 
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ webkitgtk_6_0 ];
 
