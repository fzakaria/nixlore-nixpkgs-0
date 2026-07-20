From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vigra: patch to respect CMAKE_INSTALL_INCLUDEDIR
Date: Mon, 20 Jul 2026 17:04:36 +0000
Message-ID: <543910.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
In-Reply-To: <543910@nixpkgs.nixlore.dev>
References: <543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543910/commits/d5d66ed201f2360c81aafabba42b6dd6d7a1c31f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index e6a95e4b037d..8cf1b2594b74 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     chmod +x config/run_test.sh.in
     patchShebangs --build config/run_test.sh.in
+
+    substituteInPlace vigranumpy/CMakeLists.txt  \
+      --replace-fail "''${CMAKE_INSTALL_PREFIX}/include" "''${CMAKE_INSTALL_INCLUDEDIR}"
+
+    substituteInPlace config/vigra-config.in \
+      --replace-fail "@CMAKE_INSTALL_PREFIX@/include" "@CMAKE_INSTALL_INCLUDEDIR@"
   '';
 
   cmakeFlags = [
