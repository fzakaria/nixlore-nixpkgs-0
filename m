From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: dev-2026-10 -> dev-2026-11
Date: Sat, 21 Nov 2026 08:30:35 +0000
Message-ID: <591206.patch.ed7172f347d2@nixpkgs.nixlore.dev>
In-Reply-To: <591206@nixpkgs.nixlore.dev>
References: <591206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591206/commits/ed7172f347d27c5596b8f9bb0fa2ad17f70f682e
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/odin-2026-11-compat.patch | 21 -------------------
 pkgs/by-name/ol/ols/package.nix               |  8 ++-----
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ols/odin-2026-11-compat.patch

diff --git a/pkgs/by-name/ol/ols/odin-2026-11-compat.patch b/pkgs/by-name/ol/ols/odin-2026-11-compat.patch
deleted file mode 100644
index 9eb50df25943..000000000000
--- a/pkgs/by-name/ol/ols/odin-2026-11-compat.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-From 78bf89118d626206da64f6aac46f5ec53b396361 Mon Sep 17 00:00:00 2001
-From: bennyyip <yebenmy@gmail.com>
-Date: Sun, 1 Nov 2026 15:36:02 +0800
-Subject: [PATCH] fix: io.write_quoted_string is changed
-
-Upstream: https://github.com/DanielGavin/ols/commit/78bf89118d626206da64f6aac46f5ec53b396361
-
---- a/src/server/marshal.odin
-+++ b/src/server/marshal.odin
-@@ -211,9 +211,9 @@
- 	case runtime.Type_Info_String:
- 		switch s in a {
- 		case string:
--			io.write_quoted_string(w, s, '"', nil, true) or_return
-+			json.write_quoted_json_string(w, s) or_return
- 		case cstring:
--			io.write_quoted_string(w, string(s), '"', nil, true) or_return
-+			json.write_quoted_json_string(w, string(s)) or_return
- 		}
- 
- 	case runtime.Type_Info_Boolean:
diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index c1b225360206..98fb52307498 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -8,19 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ols";
-  version = "dev-2026-10";
+  version = "dev-2026-11";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
     tag = finalAttrs.version;
-    hash = "sha256-tVg9g5aN4ovUElpDzTSLpTQUq3OEiYUaq3YO98ex8wA=";
+    hash = "sha256-D4Dpg9dQXb27zivEsgg/sjukfcfLaZC7XpCpNMMZoe8=";
   };
 
-  patches = [
-    ./odin-2026-11-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
