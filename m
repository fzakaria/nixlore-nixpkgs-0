From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlp: fix makefile patch
Date: Tue, 30 Jun 2026 15:29:54 +0000
Message-ID: <537098.patch.45de554dee6f@nixpkgs.nixlore.dev>
In-Reply-To: <537098@nixpkgs.nixlore.dev>
References: <537098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537098/commits/45de554dee6fd66881f95bdef12ee0d266fe75e4
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed the TLP_CONF variable in
c2d04fb3c35d250a9c79bc5b50a7d0ce89157f4d.

See https://github.com/linrunner/TLP/commit/c2d04fb3c35d250a9c79bc5b50a7d0ce89157f4d
---
 .../tlp/patches/0001-makefile-correctly-sed-paths.patch    | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch b/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch
index 46ac58f4099a..959861da1d48 100644
--- a/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch
+++ b/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch
@@ -22,8 +22,8 @@ diff --git a/Makefile b/Makefile
 index 41eb38d..df3abb7 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -57,17 +57,17 @@ _VAR     = $(DESTDIR)$(TLP_VAR)
- 
+@@ -70,16 +70,16 @@
+
  SED = sed \
  	-e "s|@TLPVER@|$(TLPVER)|g" \
 -	-e "s|@TLP_SBIN@|$(TLP_SBIN)|g" \
@@ -41,11 +41,10 @@ index 41eb38d..df3abb7 100644
 -	-e "s|@TLP_CONFDEF@|$(TLP_CONFDEF)|g" \
 -	-e "s|@TLP_CONFREN@|$(TLP_CONFREN)|g" \
 -	-e "s|@TLP_CONFDPR@|$(TLP_CONFDPR)|g" \
--	-e "s|@TLP_CONF@|$(TLP_CONF)|g" \
 +	-e "s|@TLP_CONFDEF@|$(_CONFDEF)|g" \
 +	-e "s|@TLP_CONFREN@|$(_CONFREN)|g" \
 +	-e "s|@TLP_CONFDPR@|$(_CONFDPR)|g" \
-+	-e "s|@TLP_CONF@|$(_CONF)|g" \
+ 	-e "s|@TLP_SDSL@|$(TLP_SDSL)|g" \
  	-e "s|@TLP_RUN@|$(TLP_RUN)|g"   \
  	-e "s|@TLP_VAR@|$(TLP_VAR)|g"
  
