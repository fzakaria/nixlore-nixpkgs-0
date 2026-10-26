From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmd: 6.55.0 -> 7.28.0
Date: Mon, 26 Oct 2026 22:09:42 +0000
Message-ID: <579407.patch.4af32e2719d7@nixpkgs.nixlore.dev>
In-Reply-To: <579407@nixpkgs.nixlore.dev>
References: <579407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579407/commits/4af32e2719d7b1915e6ddff1bed7807bf71c4e22
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/pm/pmd/package.nix      | 20 +++++++-------------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7032eae24d00..0beb2126ba7c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
+
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
   - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
   - The Zipkin tracing exporter has been removed; use OTLP.
diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
index f0752db8c885..ec3b63eb3b92 100644
--- a/pkgs/by-name/pm/pmd/package.nix
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmd";
-  version = "6.55.0";
+  version = "7.28.0";
 
   src = fetchurl {
-    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${finalAttrs.version}/pmd-bin-${finalAttrs.version}.zip";
-    hash = "sha256-Iaz5bUPLQNWRyszMHCCmb8eW6t32nqYYEllER7rHoR0=";
+    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${finalAttrs.version}/pmd-dist-${finalAttrs.version}-bin.zip";
+    hash = "sha256-+XS6Vx97wBxz//4Rut4l+8H0OGmPnpwA5Bbo1l6fusI=";
   };
 
   nativeBuildInputs = [
@@ -27,16 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 bin/run.sh $out/libexec/pmd
-    install -Dm644 lib/*.jar -t $out/lib/pmd
-
-    wrapProgram $out/libexec/pmd \
-        --prefix PATH : ${jdk8.jre}/bin \
-        --set LIB_DIR $out/lib/pmd
-
-    for app in pmd cpd cpdgui designer bgastviewer designerold ast-dump; do
-        makeWrapper $out/libexec/pmd $out/bin/$app --argv0 $app --add-flags $app
-    done
+    mkdir -p $out/bin
+    install -m755 bin/pmd $out/bin/pmd
+    cp -r lib conf $out/
+    wrapProgram $out/bin/pmd --suffix PATH : ${jdk8.jre}/bin
 
     runHook postInstall
   '';
