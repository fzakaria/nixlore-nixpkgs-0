From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] test
Date: Sat, 26 Jul 2025 11:12:04 +0000
Message-ID: <428572.patch.0620c67622aa@nixpkgs.nixlore.dev>
In-Reply-To: <428572@nixpkgs.nixlore.dev>
References: <428572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428572/commits/0620c67622aa1621230ce05afa8e818ab2ff5adc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index fd3ba67596fc..d569d91a7f2f 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -63,6 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+
   #passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
   #  ${lib.getExe finalAttrs.finalPackage} --help > $out
   #'';
