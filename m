From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencommit: cleanup, adopt, and enable tests
Date: Wed, 11 Nov 2026 04:11:18 +0000
Message-ID: <586549.patch.d9c720d4a2c0@nixpkgs.nixlore.dev>
In-Reply-To: <586549@nixpkgs.nixlore.dev>
References: <586549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586549/commits/d9c720d4a2c0dba04c306b7f5e79e1e208b3fe6c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 pkgs/by-name/op/opencommit/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index 4d1b77a4b020..fc71087ff527 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -6,32 +6,38 @@
   npm-lockfile-fix,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "opencommit";
   version = "3.3.11";
 
   src = fetchFromGitHub {
     owner = "di-sukharev";
     repo = "opencommit";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wYwZlqItbjNjdScvPIx8/8ND3FTRsXwwu6e2WI19HcU=";
     postFetch = ''
-      cd $out
       # Fix lockfile issues with bundled dependencies
-      ${lib.getExe npm-lockfile-fix} package-lock.json
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
   npmDepsHash = "sha256-ID7xdL6loDYsCYzQgLp5daTYsIEyJQGK1VoKIZjlxgU=";
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    npm run test:unit
+    runHook postCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "AI-powered commit message generator";
-    homepage = "https://www.npmjs.com/package/opencommit";
+    description = "Generate git commit messages with an LLM";
+    homepage = "https://github.com/di-sukharev/opencommit";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "oco";
   };
-
-}
+})
