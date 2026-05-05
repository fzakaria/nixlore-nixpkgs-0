From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 91/93] descent3-unwrapped: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:17 +0000
Message-ID: <516961.patch.9b28fca51964@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/9b28fca5196471f3b6e38bd65a52c2f625ac3d4a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent3-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/descent3-unwrapped/package.nix b/pkgs/by-name/de/descent3-unwrapped/package.nix
index 124a437fd806..5fea3bf65317 100644
--- a/pkgs/by-name/de/descent3-unwrapped/package.nix
+++ b/pkgs/by-name/de/descent3-unwrapped/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   passthru = {
     # The idea here is to make sure that we don’t forget to update meta.license
     # when reviewing a pull request from @r-ryantm.
-    tests.licenseInfoIsUpToDate = runCommand "${pname}-license-info-is-up-to-date" { } ''
+    tests.licenseInfoIsUpToDate = runCommand "descent3-unwrapped-license-info-is-up-to-date" { } ''
       function on_success {
         echo Test succeeded. > "$out"
       }
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
       # [4]: <https://steamdb.info/depot/273592>
       # [5]: <https://steamdb.info/depot/273593>
       # [6]: <https://github.com/DescentDevelopers/Descent3/issues/240>
-      tagConverter = writeShellScript "${pname}-tag-converter.sh" ''
+      tagConverter = writeShellScript "descent3-unwrapped-tag-converter.sh" ''
         read -r input_tag
         if [ "$input_tag" = 0 ]
         then
