From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpijul: add mirror support
Date: Thu, 04 Dec 2025 18:35:08 +0000
Message-ID: <467890.patch.a3b7a1527c1e@nixpkgs.nixlore.dev>
In-Reply-To: <467890@nixpkgs.nixlore.dev>
References: <467890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467890/commits/a3b7a1527c1e029aa51ef1171e851719ff76c881
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpijul/default.nix | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
index 3f056b26c6b7..f204c654bf8f 100644
--- a/pkgs/build-support/fetchpijul/default.nix
+++ b/pkgs/build-support/fetchpijul/default.nix
@@ -7,7 +7,11 @@
 
 lib.makeOverridable (
   {
+    # Remote to fetch
     url,
+    # Additional list of remotes specifying alternative download location to be
+    # tried in order, if the prior remote failed to fetch.
+    mirrors ? [ ],
     hash ? "",
     change ? null,
     state ? null,
@@ -36,12 +40,25 @@ lib.makeOverridable (
       installPhase = ''
         runHook preInstall
 
-        pijul clone \
-          ''${change:+--change "$change"} \
-          ''${state:+--state "$state"} \
-          --channel "$channel" \
-          "$url" \
-          "$out"
+        success=
+        for remote in $remotes; do
+          if
+            pijul clone \
+              ''${change:+--change "$change"} \
+              ''${state:+--state "$state"} \
+              --channel "$channel" \
+              "$remote" \
+              "$out"
+          then
+            success=1
+            break
+          fi
+        done
+
+        if [ -z "$success" ]; then
+          echo "Error: couldn’t clone remote from any mirror" 1>&2
+          exit 1
+        fi
 
         runHook postInstall
       '';
@@ -59,12 +76,13 @@ lib.makeOverridable (
       outputHash = if hash != "" then hash else lib.fakeHash;
 
       inherit
-        url
         change
         state
         channel
         ;
 
+      remotes = [ url ] ++ mirrors;
+
       impureEnvVars = lib.fetchers.proxyImpureEnvVars;
     }
 )
