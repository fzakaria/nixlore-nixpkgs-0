From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] duperemove: `__structuredAttrs`, `strictDeps`, `enableParallelBuilding`
Date: Tue, 09 Jun 2026 14:02:58 +0000
Message-ID: <529955.patch.f3c5497125d8@nixpkgs.nixlore.dev>
In-Reply-To: <529955@nixpkgs.nixlore.dev>
References: <529955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529955/commits/f3c5497125d813fd732965d132859a63955b73c8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duperemove/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
index 0fce7eb7f88a..b725a45d925e 100644
--- a/pkgs/by-name/du/duperemove/package.nix
+++ b/pkgs/by-name/du/duperemove/package.nix
@@ -30,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
       "lscpu" "${lib.getBin util-linux}/bin/lscpu"
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libbsd
