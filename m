From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:29:01 +0000
Message-ID: <429473.c3135721314@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135721314
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course this issue can be bypassed by just supplying `libsoup` as `propagatedBuildInput`, but that is a bit of a cheat:
```diff
diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
index ac31cbf184fb..3f6c429655c7 100644
--- a/pkgs/by-name/os/osm-gps-map/package.nix
+++ b/pkgs/by-name/os/osm-gps-map/package.nix
@@ -36,11 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # 3. fix autoconf checks
     ./port-configure-to-libsoup3.patch
-
-    # libsoup is only used internally
-    # it should only be listed as private requirement
-    # https://github.com/nzjrs/osm-gps-map/pull/108
-    ./dont-require-libsoup.patch
   ];
 
   outputs = [
@@ -58,11 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     glib
-    libsoup_3
   ];
 
   propagatedBuildInputs = [
     gtk3
+    libsoup_3
   ];
 
   meta = {
```

You might want to look into what darktable is doing though.
