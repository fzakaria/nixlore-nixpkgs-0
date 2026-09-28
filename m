From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] tahoe-lafs: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:20 +0000
Message-ID: <568021.patch.c08a141963fe@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/c08a141963fef626fafae2bb0071afc182538316
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tahoe-lafs/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
index 406ef554b90e..e8fa0aeae4ce 100644
--- a/pkgs/by-name/ta/tahoe-lafs/package.nix
+++ b/pkgs/by-name/ta/tahoe-lafs/package.nix
@@ -146,10 +146,11 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://tahoe-lafs.org/";
     license = [
       lib.licenses.gpl2Plus # or
-      {
+      (lib.licenses.mkLicense {
+        shortName = "tgppl10";
         fullName = "Transitive Grace Period Public Licence version 1.0";
         url = "https://github.com/tahoe-lafs/tahoe-lafs/blob/master/COPYING.TGPPL.rst";
-      }
+      })
     ];
     maintainers = with lib.maintainers; [ MostAwesomeDude ];
     platforms = lib.platforms.linux;
