From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: mention uw-ttyp0 update
Date: Tue, 16 Sep 2025 05:19:34 +0000
Message-ID: <443336.patch.ad7b1a561b0b@nixpkgs.nixlore.dev>
In-Reply-To: <443336@nixpkgs.nixlore.dev>
References: <443336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443336/commits/ad7b1a561b0bf3c34452233a6237e55790fe78c4
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md       |  3 +++
 pkgs/by-name/uw/uw-ttyp0/determinism.patch | 13 -------------
 2 files changed, 3 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/by-name/uw/uw-ttyp0/determinism.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a98d2f468196..e5531c8ce443 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -40,6 +40,9 @@
   backend even if NCG is available. In this case, it is best to use the `forceLlvmCodegenBackend` helper.
   In all other cases, like linking against `libLLVM`, Haskell packages should use the appropriate version of `llvmPackages` from `pkgs`.
 
+- `uw-ttyp0` has been updated to version 2.1. The filenames of the OTB and PSF fonts have been changed to match the upstream naming convention.
+  If you were loading a font by path, for example in the `console.font` NixOS option, remember to update the filename accordingly.
+
 - `base16-builder` node package has been removed due to lack of upstream maintenance.
 
 - `python3Packages.bjoern` has been removed, as the upstream is unmaintained and it depends on a 14-year-old version of http-parser with numerous vulnerabilities.
diff --git a/pkgs/by-name/uw/uw-ttyp0/determinism.patch b/pkgs/by-name/uw/uw-ttyp0/determinism.patch
deleted file mode 100644
index 8546ad35933f..000000000000
--- a/pkgs/by-name/uw/uw-ttyp0/determinism.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile.in b/Makefile.in
-index b9736cd..5740412 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -76,7 +76,7 @@ bdf : $(bdf)
- 
- genpcf/%.pcf.gz : genbdf/%.bdf
- 	$(BDFTOPCF) $< > $(@:.pcf.gz=.pcf)
--	gzip -9 -f $(@:.pcf.gz=.pcf)
-+	gzip -n -9 -f $(@:.pcf.gz=.pcf)
- 
- genbdf/t0-11-uni.bdf : bdf/t0-11.bdf bdf/t0-12.bdf VARIANTS.dat mgl/unicode.mgl
- 	$(MKSHALLOW) bdf/t0-12.bdf | cat - bdf/t0-11.bdf | $(BDFMANGLE) - VARIANTS.dat mgl/unicode.mgl > $@
