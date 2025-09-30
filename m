From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] jq: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:21 +0000
Message-ID: <447520.patch.ef7751db24dd@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/ef7751db24dd3938b04debfb7bea92860b63a37d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index b2a0941a79fe..9983234accb1 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -79,7 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!onigurumaSupport) "--with-oniguruma=no"
   # jq is linked to libjq:
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}"
+  ++ lib.optionals stdenv.hostPlatform.isCygwin [
+    # these are both in -lm, but not in the headers, which confuses AC
+    "ac_cv_lib_m_scalb=no"
+    "ac_cv_lib_m_significand=no"
+  ];
+
+  makeFlags = lib.optional stdenv.hostPlatform.isCygwin "libjq_la_LDFLAGS=-no-undefined";
 
   # jq binary includes the whole `configureFlags` in:
   # https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100
@@ -93,7 +100,9 @@ stdenv.mkDerivation (finalAttrs: {
       "$bin/bin/jq"
   '';
 
-  doInstallCheck = true;
+  doInstallCheck =
+    # shtest aborts: https://github.com/jqlang/jq/issues/3129
+    !stdenv.hostPlatform.isCygwin;
   installCheckTarget = "check";
 
   preInstallCheck = ''
