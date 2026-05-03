From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] apkid: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:53 +0000
Message-ID: <516135.patch.1ebfec2bfbbd@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/1ebfec2bfbbdea20cb154f9deb987096a046876a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apkid/package.nix b/pkgs/by-name/ap/apkid/package.nix
index db52137908a9..dd8e9d245ff1 100644
--- a/pkgs/by-name/ap/apkid/package.nix
+++ b/pkgs/by-name/ap/apkid/package.nix
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   postPatch = ''
     # We have dex support enabled in yara-python
     substituteInPlace setup.py \
-      --replace "yara-python-dex>=1.0.1" "yara-python"
+      --replace-fail "yara-python-dex>=1.0.1" "yara-python"
   '';
 
   build-system = with python3.pkgs; [ setuptools ];
