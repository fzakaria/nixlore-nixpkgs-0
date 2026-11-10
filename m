From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gi-docgen: don't check Python metadata
Date: Tue, 10 Nov 2026 17:57:24 +0000
Message-ID: <586294.patch.d37ae45b2bd8@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294/commits/d37ae45b2bd8a36994cb46f522dac41c63c6595b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gi-docgen/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
index c8d63189d284..9daea4a30233 100644
--- a/pkgs/by-name/gi/gi-docgen/package.nix
+++ b/pkgs/by-name/gi/gi-docgen/package.nix
@@ -48,6 +48,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "${python3}" ""
   '';
 
+  # doesn't produce .dist-info/METADATA
+  dontCheckPythonMetadata = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gi-docgen";
