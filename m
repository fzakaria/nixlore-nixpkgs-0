From: "Alvaro Viejo" <alvaro.viejo@yoquec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smithy-language-server: adds updateScript
Date: Wed, 09 Dec 2026 01:50:57 +0000
Message-ID: <599664.patch.40fdbf9bcdd7@nixpkgs.nixlore.dev>
In-Reply-To: <599664@nixpkgs.nixlore.dev>
References: <599664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599664/commits/40fdbf9bcdd7b49994280dd9e8e58b8d93dfa788
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sm/smithy-language-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
index 2eadb7e96f00..fa7eca057f41 100644
--- a/pkgs/by-name/sm/smithy-language-server/package.nix
+++ b/pkgs/by-name/sm/smithy-language-server/package.nix
@@ -6,6 +6,8 @@
   jre,
   gradle,
   runCommand,
+  writeShellScript,
+  nix-update,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-language-server";
@@ -58,6 +60,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeShellScript "update-smithy-language-server" ''
+    ${lib.getExe nix-update} smithy-language-server
+    $(nix-build -A smithy-language-server.mitmCache.updateScript --no-out-link)
+  '';
+
   passthru.tests = {
     help = runCommand "${finalAttrs.pname}-help-test" { } ''
       ${lib.getExe finalAttrs.finalPackage} --help &> $out
