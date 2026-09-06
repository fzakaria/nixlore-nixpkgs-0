From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertx: migrate to typescript 7
Date: Sun, 06 Sep 2026 16:26:45 +0000
Message-ID: <560599.patch.668f52b10269@nixpkgs.nixlore.dev>
In-Reply-To: <560599@nixpkgs.nixlore.dev>
References: <560599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560599/commits/668f52b1026934aa6f4b16b9aa603d8d09318847
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertx/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index 33fb96f5d078..d0435bb92135 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -6,7 +6,7 @@
   # Build deps
   bun,
   tailwindcss_4,
-  typescript_5,
+  typescript_7,
   makeBinaryWrapper,
 
   # Runtime deps
@@ -78,10 +78,17 @@ in
 stdenvNoCC.mkDerivation {
   inherit pname version src;
 
+  # tsconfig.json:13:5 - error TS5102: Option 'downlevelIteration' has been removed. Please remove it from your configuration.
+  # https://github.com/C4illin/ConvertX/pull/615
+  postPatch = ''
+    substituteInPlace tsconfig.json \
+      --replace-fail '"downlevelIteration": true,' ""
+  '';
+
   nativeBuildInputs = [
     makeBinaryWrapper
     tailwindcss_4
-    typescript_5
+    typescript_7
   ];
 
   dontConfigure = true;
