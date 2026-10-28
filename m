From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wesnoth-devel: 1.19.28 -> 1.19.29
Date: Wed, 28 Oct 2026 13:57:26 +0000
Message-ID: <580067.patch.ef7c41730829@nixpkgs.nixlore.dev>
In-Reply-To: <580067@nixpkgs.nixlore.dev>
References: <580067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580067/commits/ef7c4173082925d363498c0bff098f0620b2ccd3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index 13c9e8a9aa44..a3e817a7538d 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -59,7 +59,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.28" else "1.18.8";
+  version = if enableDevel then "1.19.29" else "1.18.8";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableDevel then
-        "sha256-5S2kgqn+HZIPguQP+FYaK79Cvx0IRnmcGSeWPQflt/g="
+        "sha256-z2z0CZUMAwOiPgin69aEWXQkSqJHg9Y5pzSsTYUtSGo="
       else
         "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
   };
@@ -110,8 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace packaging/org.wesnoth.Wesnoth${suffix}.desktop \
       --replace-fail "Name=Battle for Wesnoth" "Name=Battle for Wesnoth${suffix}" \
-      --replace-fail "Exec=sh -c \"wesnoth >/dev/null 2>&1\"" "Exec=sh -c \"wesnoth${suffix} >/dev/null 2>&1\"" \
-      --replace-fail "Exec=sh -c \"wesnoth -e  >/dev/null 2>&1\"" "Exec=sh -c \"wesnoth${suffix} -e  >/dev/null 2>&1\""
+      --replace-fail "Exec=wesnoth" "Exec=wesnoth${suffix}"
 
     substituteInPlace packaging/org.wesnoth.Wesnoth${suffix}.appdata.xml \
       --replace-fail "<name>Battle for Wesnoth</name>" "<name>Battle for Wesnoth${suffix}</name>" \
@@ -147,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/bin"
     ln -s "$app_contents/MacOS/wesnothd${suffix}" "$out/bin/wesnothd${suffix}"
 
-    # Symlinking the game binary is unsifficient as it would be unable to
+    # Symlinking the game binary is insufficient as it would be unable to
     # find the bundle resources
     makeBinaryWrapper "$app_bundle/Contents/MacOS/wesnoth${suffix}" "$out/bin/wesnoth${suffix}"
   '';
