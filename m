From: "xxxxdc" <x2357110169@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge: backport CVE-2026-139880
Date: Tue, 08 Dec 2026 06:12:48 +0000
Message-ID: <599080.patch.fb78a0a99a65@nixpkgs.nixlore.dev>
In-Reply-To: <599080@nixpkgs.nixlore.dev>
References: <599080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599080/commits/fb78a0a99a65d0ba786d8ab576f0c5481d4ffb56
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../fo/fontforge/CVE-2026-139880.patch        | 28 +++++++++++++++++++
 pkgs/by-name/fo/fontforge/package.nix         |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fo/fontforge/CVE-2026-139880.patch

diff --git a/pkgs/by-name/fo/fontforge/CVE-2026-139880.patch b/pkgs/by-name/fo/fontforge/CVE-2026-139880.patch
new file mode 100644
index 000000000000..c8467298f485
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge/CVE-2026-139880.patch
@@ -0,0 +1,28 @@
+diff --git a/fontforge/fvimportbdf.c b/fontforge/fvimportbdf.c
+index 0e51bde..4562e9a 100644
+--- a/fontforge/fvimportbdf.c
++++ b/fontforge/fvimportbdf.c
+@@ -1746,8 +1746,12 @@ static void PcfReadEncodingsNames(FILE *file,struct toc *toc,SplineFont *sf,
+ 	for ( i=0; i<cnt; ++i )
+ 	    offsets[i] = getformint32(file,format);
+ 	stringsize = getformint32(file,format);
+-	string = malloc(stringsize);
+-	fread(string,1,stringsize,file);
++	if ( stringsize<0 ) stringsize = 0;
++	string = malloc((size_t)stringsize+1);
++	if ( string!=NULL ) {
++	    fread(string,1,stringsize,file);
++	    string[stringsize] = '\0';
++	}
+     }
+     if ( pcfSeekToType(file,toc,PCF_BDF_ENCODINGS) &&
+ 	    ((format = getint32(file))&PCF_FORMAT_MASK)==PCF_DEFAULT_FORMAT ) {
+@@ -1769,7 +1773,7 @@ static void PcfReadEncodingsNames(FILE *file,struct toc *toc,SplineFont *sf,
+     cnt = b->glyphcnt;
+     for ( i=0; i<cnt; ++i ) {
+ 	const char *name;
+-	if ( string!=NULL ) name = string+offsets[i];
++	if ( string!=NULL && offsets[i]>=0 && offsets[i]<stringsize ) name = string+offsets[i];
+ 	else name = ".notdef";
+ 	encs[i] = figureProperEncoding(sf,map,b,encs[i],name,-1,-1,encname);
+ 	if ( encs[i]!=-1 ) {
diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 027f849ca5d8..8b222f8f04d2 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/fontforge/fontforge/commit/6aea6db5da332d8ac94e3501bb83c1b21f52074d.patch";
       hash = "sha256-3KsWSXVRpPJbytVmzjExCGw6IaCgcrKwqQGRKpQAOiY=";
     })
+    ./CVE-2026-139880.patch
   ];
 
   # use $SOURCE_DATE_EPOCH instead of non-deterministic timestamps
