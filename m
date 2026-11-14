From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mariokart64recomp: support PIC jump tables
Date: Sat, 14 Nov 2026 17:16:48 +0000
Message-ID: <588280.patch.12b348992393@nixpkgs.nixlore.dev>
In-Reply-To: <588280@nixpkgs.nixlore.dev>
References: <588280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588280/commits/12b348992393ab728ae82274bd2eec70df0a7b17
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariokart64recomp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/mariokart64recomp/package.nix b/pkgs/by-name/ma/mariokart64recomp/package.nix
index 86474d576c5f..7108074847d1 100644
--- a/pkgs/by-name/ma/mariokart64recomp/package.nix
+++ b/pkgs/by-name/ma/mariokart64recomp/package.nix
@@ -69,6 +69,14 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
       extraPrefix = "lib/RmlUi/";
       hash = "sha256-oIyPlnBsLcrGIbylT16i5SLttyXmzF5ZP1js/JDRG3o=";
     })
+    # Required for N64Recomp commit 598ce20: Live recompiler support for PIC jump tables
+    (fetchpatch {
+      name = "n64modernruntime-pic.patch";
+      url = "https://github.com/N64Recomp/N64ModernRuntime/commit/e4342ae030a9d94aa97a81aafd3368ed7daa74df.patch";
+      relative = "librecomp";
+      extraPrefix = "lib/N64ModernRuntime/librecomp/";
+      hash = "sha256-pheuE+ABN9DZDeWDv5NFCoP+0dT8DGps6YKdsdTf0Os=";
+    })
   ];
 
   nativeBuildInputs = [
