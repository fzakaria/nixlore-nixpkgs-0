From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] wireplumber: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:36 +0000
Message-ID: <573073.patch.8eb8df7889a4@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/8eb8df7889a4eb767e98da45bc888d89de2a3f22
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireplumber/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index e358aa4cd895..ab43eefa5028 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (enableDocs || enableGI) [
     doxygen
-    (python3.pythonOnBuildForHost.withPackages (
+    (python3.withPackages (
       ps:
       with ps;
       lib.optionals enableDocs [
