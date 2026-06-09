From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] diffutils: `enableParallelBuilding`
Date: Tue, 09 Jun 2026 19:17:44 +0000
Message-ID: <530048.patch.a007159ee157@nixpkgs.nixlore.dev>
In-Reply-To: <530048@nixpkgs.nixlore.dev>
References: <530048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530048/commits/a007159ee157c986b2e6afc3f1d7e455d8f2ec7e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/diffutils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index 2e69a4c05668..1bc957a228d8 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     "info"
   ];
 
+  enableParallelBuilding = true;
+
   patches = [
     # Fixes test-float-h failure on ppc64 with C23
     # https://lists.gnu.org/archive/html/bug-gnulib/2025-07/msg00021.html
