From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathmod: 12.1 -> 13.0
Date: Tue, 28 Oct 2025 19:41:04 +0000
Message-ID: <456551.patch.ab25ffc65af3@nixpkgs.nixlore.dev>
In-Reply-To: <456551@nixpkgs.nixlore.dev>
References: <456551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456551/commits/ab25ffc65af3587f8368cc73b73e71a21885c355
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathmod/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mathmod/package.nix b/pkgs/by-name/ma/mathmod/package.nix
index 2eec8e24f29d..02af5659929b 100644
--- a/pkgs/by-name/ma/mathmod/package.nix
+++ b/pkgs/by-name/ma/mathmod/package.nix
@@ -7,19 +7,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mathmod";
-  version = "12.1";
+  version = "13.0";
 
   src = fetchFromGitHub {
     owner = "parisolab";
     repo = "mathmod";
     tag = finalAttrs.version;
-    hash = "sha256-gDIYDXI9X24JAM1HP10EhJXkHZV2X8QngD5KPCUqdyI=";
+    hash = "sha256-+UR8Tk20StplyNqPDNxR0HfjAzAru4r+WtVsW81LR9c=";
   };
 
   patches = [ ./fix-paths.patch ];
 
   postPatch = ''
-    substituteInPlace MathMod.pro --subst-var out
+    substituteInPlace MathMod.pro \
+      --replace-fail "@out@" "$out"
   '';
 
   nativeBuildInputs = with libsForQt5; [
