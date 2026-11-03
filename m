From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ols: patch compatibility with odin dev-2026-11
Date: Tue, 03 Nov 2026 19:13:13 +0000
Message-ID: <582797.patch.d6a1c1eeede1@nixpkgs.nixlore.dev>
In-Reply-To: <582797@nixpkgs.nixlore.dev>
References: <582797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582797/commits/d6a1c1eeede16e6feceb89ecf072d6129bf65b6c
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/odin-2026-11-compat.patch | 21 +++++++++++++++++++
 pkgs/by-name/ol/ols/package.nix               |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ol/ols/odin-2026-11-compat.patch

diff --git a/pkgs/by-name/ol/ols/odin-2026-11-compat.patch b/pkgs/by-name/ol/ols/odin-2026-11-compat.patch
new file mode 100644
index 000000000000..9eb50df25943
--- /dev/null
+++ b/pkgs/by-name/ol/ols/odin-2026-11-compat.patch
@@ -0,0 +1,21 @@
+From 78bf89118d626206da64f6aac46f5ec53b396361 Mon Sep 17 00:00:00 2001
+From: bennyyip <yebenmy@gmail.com>
+Date: Sun, 1 Nov 2026 15:36:02 +0800
+Subject: [PATCH] fix: io.write_quoted_string is changed
+
+Upstream: https://github.com/DanielGavin/ols/commit/78bf89118d626206da64f6aac46f5ec53b396361
+
+--- a/src/server/marshal.odin
++++ b/src/server/marshal.odin
+@@ -211,9 +211,9 @@
+ 	case runtime.Type_Info_String:
+ 		switch s in a {
+ 		case string:
+-			io.write_quoted_string(w, s, '"', nil, true) or_return
++			json.write_quoted_json_string(w, s) or_return
+ 		case cstring:
+-			io.write_quoted_string(w, string(s), '"', nil, true) or_return
++			json.write_quoted_json_string(w, string(s)) or_return
+ 		}
+ 
+ 	case runtime.Type_Info_Boolean:
diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index ab325555be16..c1b225360206 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tVg9g5aN4ovUElpDzTSLpTQUq3OEiYUaq3YO98ex8wA=";
   };
 
+  patches = [
+    ./odin-2026-11-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
