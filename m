From: "mhem" <mhem@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: 1.120.0 -> 1.121.0
Date: Fri, 15 May 2026 19:22:56 +0000
Message-ID: <520603.patch.9631f6343e61@nixpkgs.nixlore.dev>
In-Reply-To: <520603@nixpkgs.nixlore.dev>
References: <520603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520603/commits/9631f6343e614c9b5cf0dcf266c92ae326b67926
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 |  5 +++++
 .../editors/vscode/update-vscode.sh             | 10 +++++++++-
 pkgs/applications/editors/vscode/vscode.nix     | 17 +++++++++--------
 3 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b88bf12a1a69..2382373c4aa7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17914,6 +17914,11 @@
     githubId = 323199;
     name = "Mihai Maruseac";
   };
+  mihem = {
+    github = "mihem";
+    githubId = 46907494;
+    name = "mihem";
+  };
   mihnea-s = {
     email = "mihn.stn@gmail.com";
     github = "mihnea-s";
diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index 5c07cd0a83bd..c9133890de1b 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -41,7 +41,15 @@ for system in $systems; do
   update-source-version vscode $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
 done
 
-rev=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/git/ref/tags/$latestVersion | jq --raw-output .object.sha)
+# The VS Code update server uses an internal build commit that differs from the git tag commit.
+# We derive it from the redirect URL returned by the version-based server download endpoint.
+serverUrl="https://update.code.visualstudio.com/$(printf '%s' "$latestVersion" | awk -F. '{if(NF==2) print $1"."$2".0"; else print}')/server-linux-x64/stable"
+rev=$(curl --fail --silent --head "$serverUrl" | grep -i '^location:' | grep -oE '[0-9a-f]{40}')
+if [[ -z "$rev" ]]; then
+  echo "Error: Could not determine build commit from update server redirect"
+  exit 1
+fi
+echo "build commit (rev): $rev"
 vscodeServerHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url https://update.code.visualstudio.com/commit:$rev/server-linux-x64/stable))
 update-source-version vscode $rev $vscodeServerHash --version-key=rev --source-key=vscodeServer.src --ignore-same-version --ignore-same-hash
 
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 6733b5b7405b..23afee535a67 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -35,17 +35,17 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-UQQm6yPTML8l2E/ojkmgjZZdayGVe4Lhlq98z3vdiCs=";
-      x86_64-darwin = "sha256-+RuW3PctXg536b17B0ECPRJw18Lllr7sAmEgxCD62c0=";
-      aarch64-linux = "sha256-acDR0FNM1Bc+Kz2+5dAB7Vwr0MhGuyLcqRcxK2TrG68=";
-      aarch64-darwin = "sha256-VVomU5DMMPcnIBEPX0DTvujqeUSJvwnQE1zVIO+pmpc=";
-      armv7l-linux = "sha256-FmLT3QijYCVEvEyhsJHgTVOTojQUYHt8NPBXDr0NXao=";
+      x86_64-linux = "sha256-jPJMxBRBRT4R6P4a6eWNMpcOI9ztOZg1xLCQQmPWaCA=";
+      x86_64-darwin = "sha256-2ReidWJXYyunW9g0n5kc1nh13rHBrq3iAA0bG2VpRxM=";
+      aarch64-linux = "sha256-xLwtsFF1mkpyKbaLcSa6Onl/h9PqkiNzowcFkQLGG4U=";
+      aarch64-darwin = "sha256-3XKpLgJDH8CDf7BzIdFG8ApxxeYqh+ZiPzTL/oYMgrc=";
+      armv7l-linux = "sha256-B9y0cTrHpPxPqUboim0Js5RJ2TMnpNTmOXPOw8fM1kc=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.120.0";
+  version = "1.121.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -53,7 +53,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "0958016b2af9f09bb4257e0df4a95e2f90590f9f";
+  rev = "f6cfa2ea2403534de03f069bdf160d06451ed282";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -86,7 +86,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-96dYU+xdw00yb+nXy5f92sg0GrR9plkamSgm72CqKnM=";
+      hash = "sha256-TdffAWOhL1Sl7YpaLsPIbnv/qoYToFvfv7R8kgR4XyI=";
     };
     stdenv = stdenvNoCC;
   };
@@ -122,6 +122,7 @@ buildVscode {
       wetrustinprize
       oenu
       yuannan
+      mihem
     ];
     platforms = [
       "x86_64-linux"
