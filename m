From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbst: remove PostInstallCheckPhase
Date: Mon, 09 Feb 2026 02:23:44 +0000
Message-ID: <488559.patch.1ee03aed1aa9@nixpkgs.nixlore.dev>
In-Reply-To: <488559@nixpkgs.nixlore.dev>
References: <488559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488559/commits/1ee03aed1aa943344efe85119300bbde3ccc254f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should've been postInstallCheckPhase, but in fact, the check would fail anyway.
Otherwise, replacing with versionCheckHook would've been nice.
---
 pkgs/by-name/kb/kbst/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/kb/kbst/package.nix b/pkgs/by-name/kb/kbst/package.nix
index ed481112b284..fc3fef84d1cf 100644
--- a/pkgs/by-name/kb/kbst/package.nix
+++ b/pkgs/by-name/kb/kbst/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kbst";
     repo = "kbst";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tbSYNJp/gzEz+wEAe3bvIiZL5axZvW+bxqTOBkYSpMY=";
   };
 
@@ -33,11 +33,6 @@ buildGoModule (finalAttrs: {
 
   doCheck = false;
 
-  doPostInstallCheck = true;
-  PostInstallCheckPhase = ''
-    $out/bin/kbst help | grep v${finalAttrs.version} > /dev/null
-  '';
-
   meta = {
     description = "Kubestack framework CLI";
     mainProgram = "kbst";
