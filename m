From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frigate: fix pandas 3.0 compat
Date: Sat, 11 Jul 2026 00:03:27 +0000
Message-ID: <540548.patch.afa865a008bf@nixpkgs.nixlore.dev>
In-Reply-To: <540548@nixpkgs.nixlore.dev>
References: <540548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540548/commits/afa865a008bfc6df7edd15bc1ab5812133cfcdb7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix          |  3 +++
 pkgs/by-name/fr/frigate/pandas3-compat.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/fr/frigate/pandas3-compat.patch

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 3bd08094e6a3..024fdc31b76d 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -102,6 +102,9 @@ python3Packages.buildPythonApplication rec {
     # Fix excessive trailing whitespaces in process commandlines
     # https://github.com/blakeblackshear/frigate/pull/22089
     ./proc-cmdline-strip.patch
+
+    # Fix more granular dtype resultion in Pandas 3.0
+    ./pandas3-compat.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/fr/frigate/pandas3-compat.patch b/pkgs/by-name/fr/frigate/pandas3-compat.patch
new file mode 100644
index 000000000000..466e45e0153f
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/pandas3-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/frigate/api/review.py b/frigate/api/review.py
+index 76619dcb2..f72c0efc3 100644
+--- a/frigate/api/review.py
++++ b/frigate/api/review.py
+@@ -660,7 +660,7 @@ def motion_activity(
+             df.iloc[i : i + chunk, 0] = 0.0
+ 
+     # change types for output
+-    df.index = df.index.astype(int) // (10**9)
++    df.index = df.index.as_unit("s").astype("int64")
+     normalized = df.reset_index().to_dict("records")
+     return JSONResponse(content=normalized)
+ 
