From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gtk-doc: don't check Python metadata
Date: Tue, 10 Nov 2026 17:57:23 +0000
Message-ID: <586294.patch.10b6346a186a@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294/commits/10b6346a186a564905c14fe173b5dba3c8d5da12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-doc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
index 542ea8b19a3b..50d82bff7b61 100644
--- a/pkgs/by-name/gt/gtk-doc/package.nix
+++ b/pkgs/by-name/gt/gtk-doc/package.nix
@@ -78,6 +78,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "${python3}" ""
   '';
 
+  # doesn't produce .dist-info/METADATA
+  dontCheckPythonMetadata = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gtk-doc";
