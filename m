From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "libcap_ng: disable tests on static"
Date: Mon, 14 Sep 2026 13:17:28 +0000
Message-ID: <563204.patch.8eb007966657@nixpkgs.nixlore.dev>
In-Reply-To: <563204@nixpkgs.nixlore.dev>
References: <563204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563204/commits/8eb0079666578b45efbb34dfc87681c0c7b1813b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 18219b32ad562755274e15f7c1797391931c3e30.
---
 pkgs/by-name/li/libcap_ng/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index 3876bebaa1e7..a7d3b1ddb757 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -101,9 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # assumption: build machine runs linux kernel 5.0 or newer
   # see https://github.com/stevegrubb/libcap-ng?tab=readme-ov-file#note-to-distributions
-  # disabled on static due to symbol collision in test file compilation
-  # see https://github.com/stevegrubb/libcap-ng/issues/85
-  doCheck = !stdenv.hostPlatform.isStatic;
+  doCheck = true;
 
   pythonImportsCheck = [
     "capng"
