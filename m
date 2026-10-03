From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-learn: fix eval
Date: Sat, 03 Oct 2026 21:24:17 +0000
Message-ID: <569969.patch.f1ea0f10996e@nixpkgs.nixlore.dev>
In-Reply-To: <569969@nixpkgs.nixlore.dev>
References: <569969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569969/commits/f1ea0f10996ebd8d43b60d40c28579ea5ebf5865
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-learn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 6ad1cea1f55c..3047ad1bbc30 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -137,7 +137,7 @@ buildPythonPackage (finalAttrs: {
         minor = lib.versions.minor finalAttrs.version;
         dashVer = lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version;
       in
-      "https://scikit-learn.org/stable/whats_new/v${finalAttrs.major}.${finalAttrs.minor}.html#version-${finalAttrs.dashVer}";
+      "https://scikit-learn.org/stable/whats_new/v${major}.${minor}.html#version-${dashVer}";
     homepage = "https://scikit-learn.org";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ davhau ];
