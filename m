From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libnvme: refactor patchShebangs usage
Date: Sun, 27 Sep 2026 20:41:07 +0000
Message-ID: <567637.patch.23e64a6708e3@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/23e64a6708e3f47b47dc5745aee957c8bdf7f6b8
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 3ebe6c6fca3f..c17ae390c0d6 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -42,9 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    patchShebangs scripts
-    substituteInPlace test/sysfs/tree-diff.sh test/config/config-diff.sh \
-      --replace-fail /bin/bash ${bash}/bin/bash
+    chmod +x test/sysfs/tree-diff.sh test/config/config-diff.sh
+    patchShebangs --build scripts test
   '';
 
   nativeBuildInputs = [
