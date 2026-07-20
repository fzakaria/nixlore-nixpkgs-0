From: "toporiame." <popply.soma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: on overriding and excluding packages from TeX Live collections
Date: Mon, 20 Jul 2026 19:42:54 +0000
Message-ID: <543957.patch.61a08c7acda6@nixpkgs.nixlore.dev>
In-Reply-To: <543957@nixpkgs.nixlore.dev>
References: <543957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543957/commits/61a08c7acda6e5bd8db4c73d807fb593a4b6decf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document a method to override package or collection dependencies with texlive.withPackages

Co-authored-by: Vincenzo Mantova <1962985+xworld21@users.noreply.github.com>
(cherry picked from commit fb957e8b7c0086c232efc03548d2342d134bec2c)
---
 doc/languages-frameworks/texlive.section.md | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index f380cc4c5a92..391cb48633c3 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -32,6 +32,21 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
   )
   ```
 
+- Packages can be overriden by passing a new package with the same `pname` to `.withPackages`. For instance, the following replaces Asymptote with the version from Nixpkgs, which is usually more up to date:
+  ```nix
+  texliveMedium.withPackages (ps: [ asymptote ])
+  ```
+
+- To exclude a package from a collection, use an empty override as below:
+  ```nix
+  texliveBasic.withPackages (
+    ps: with ps; [
+      collection-bibtexextra
+      { pname = "bib2gls"; }
+    ]
+  )
+  ```
+
 - To add the documentation for all packages in the environment, use
   ```nix
   texliveSmall.overrideAttrs { withDocs = true; }
