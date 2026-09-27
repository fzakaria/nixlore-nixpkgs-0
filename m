From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-utils: add versionCheckHook
Date: Sun, 27 Sep 2026 12:53:53 +0000
Message-ID: <567481.patch.82a6d6b24696@nixpkgs.nixlore.dev>
In-Reply-To: <567481@nixpkgs.nixlore.dev>
References: <567481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567481/commits/82a6d6b2469631dea3ccf2d7475273b4e5afa5e6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-utils/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index e4c1acab14ea..2a8d135fea53 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   runCommand,
   writeText,
+  versionCheckHook,
   # docs deps
   libxslt,
   docbook_xml_dtd_412,
@@ -333,6 +334,10 @@ stdenv.mkDerivation (finalAttrs: {
     map (resholve.phraseSolution "xdg-utils-resholved") solutions
   );
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/xdg-terminal";
+
   passthru.tests.xdg-mime =
     runCommand "xdg-mime-test"
       {
