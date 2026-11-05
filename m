From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tes3cmd: modernize
Date: Thu, 05 Nov 2026 14:50:29 +0000
Message-ID: <583647.patch.966db508a4e1@nixpkgs.nixlore.dev>
In-Reply-To: <583647@nixpkgs.nixlore.dev>
References: <583647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583647/commits/966db508a4e104f7deed8b2fbb0881ba67e474c6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tes3cmd/package.nix | 34 ++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/te/tes3cmd/package.nix b/pkgs/by-name/te/tes3cmd/package.nix
index c05bc7577af4..6b8338f4364e 100644
--- a/pkgs/by-name/te/tes3cmd/package.nix
+++ b/pkgs/by-name/te/tes3cmd/package.nix
@@ -1,34 +1,48 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
-  perlPackages,
+  perl,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tes3cmd";
   version = "0.40-pre-release-2";
 
   src = fetchFromGitHub {
     owner = "john-moonsugar";
     repo = "tes3cmd";
-    rev = "f72e9ed9dd18e8545dd0dc2a4056c250cf505790";
-    sha256 = "01zqplp8yb0xnl54963n0zkz66rf3hn2x3i255jlhdhx1c43jba7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ry05CAsdNkhlKSKOLiwcLhvz5wd2mEQKtR0sjy69+Ac=";
   };
 
-  buildInputs = [ perlPackages.perl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ perl ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp tes3cmd $out/bin/tes3cmd
+    runHook preInstall
+
+    install -Dm755 tes3cmd -t $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  preVersionCheck = ''
+    version=${lib.toUpper finalAttrs.version}
   '';
 
   meta = {
     description = "Command line tool for examining and modifying plugins for the Elder Scrolls game Morrowind by Bethesda Softworks";
     mainProgram = "tes3cmd";
     homepage = "https://github.com/john-moonsugar/tes3cmd";
+    changelog = "https://github.com/john-moonsugar/tes3cmd/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.marius851000 ];
+    maintainers = with lib.maintainers; [ marius851000 ];
     platforms = lib.platforms.linux;
   };
-}
+})
