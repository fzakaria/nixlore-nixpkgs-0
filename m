From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteo-qt: fix build with qt-6.11
Date: Wed, 06 May 2026 00:29:23 +0000
Message-ID: <517073.patch.0c02be65242d@nixpkgs.nixlore.dev>
In-Reply-To: <517073@nixpkgs.nixlore.dev>
References: <517073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517073/commits/0c02be65242d3fa51350dacb08151a60f19c9f34
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteo-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
index 662aac97990f..ceb2d3254eea 100644
--- a/pkgs/by-name/me/meteo-qt/package.nix
+++ b/pkgs/by-name/me/meteo-qt/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "lrelease-pro-qt6" "${qt6.qttools}/libexec/lrelease-pro"
+      --replace-fail "lrelease-pro-qt6" "${qt6.qttools}/bin/lrelease-pro"
   '';
 
   nativeBuildInputs = [
