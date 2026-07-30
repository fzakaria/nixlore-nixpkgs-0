From: "Tristan Partin" <tristan@partin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: use $pname variable in postInstall script
Date: Thu, 30 Jul 2026 20:42:09 +0000
Message-ID: <547525.patch.0d5d53914235@nixpkgs.nixlore.dev>
In-Reply-To: <547525@nixpkgs.nixlore.dev>
References: <547525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547525/commits/0d5d53914235882011957a3162cec17b093953b3
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Tristan Partin <tristan@partin.io>
---
 pkgs/by-name/he/herdr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 8f5c12c9d8d5..64c58df0e19b 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    install -Dm444 SKILL.md -t $out/share/herdr/skills/herdr
+    install -Dm444 SKILL.md -t $out/share/$pname/skills/$pname
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd herdr \
