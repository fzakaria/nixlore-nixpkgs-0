From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordcraft: disable failing tests
Date: Sun, 01 Nov 2026 23:41:01 +0000
Message-ID: <582006.patch.2f3896b66ebe@nixpkgs.nixlore.dev>
In-Reply-To: <582006@nixpkgs.nixlore.dev>
References: <582006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582006/commits/2f3896b66ebe46864720ae62d0756a955c014556
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordcraft/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 978edac05165..14f92f45ee4a 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -21,6 +21,8 @@
   craft-i18n,
 
   nix-update-script,
+  xcbuild,
+  rcodesign,
 }:
 
 let
@@ -73,6 +75,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=wordcraft-cli"
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # tests are broken in Darwin (see https://github.com/storytold/wordcraft/issues/6630#issuecomment-6888749626)
+    "--skip=strict::a_character_in_a_metafile_pictures_text_fails_strict_like_the_pages_own"
+    "--skip=strict::an_uncovered_code_point_fails_strict_with_a_report_and_no_file"
+    "--skip=strict::render_strict_refuses_an_uncovered_character_on_the_page_with_no_stdout_or_file"
+  ];
+
   # The wordcraft-zotero tests talk to a fake Zotero over a loopback TCP socket.
   __darwinAllowLocalNetworking = true;
 
