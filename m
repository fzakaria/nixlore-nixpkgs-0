From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] pokete: expand pythonPath bash array for structuredAttrs
Date: Fri, 23 Jan 2026 13:38:55 +0000
Message-ID: <483072.patch.4a5c266019ad@nixpkgs.nixlore.dev>
In-Reply-To: <483072@nixpkgs.nixlore.dev>
References: <483072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483072/commits/4a5c266019ad3f07cb6d780414900f326ca2eff9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokete/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokete/package.nix b/pkgs/by-name/po/pokete/package.nix
index a0ab1709dd02..357047356d24 100644
--- a/pkgs/by-name/po/pokete/package.nix
+++ b/pkgs/by-name/po/pokete/package.nix
@@ -37,7 +37,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   postFixup = ''
-    wrapPythonProgramsIn $out/share/pokete "$pythonPath"
+    wrapPythonProgramsIn $out/share/pokete "''${pythonPath[*]}"
   '';
 
   passthru.tests = {
