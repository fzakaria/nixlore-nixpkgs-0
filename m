From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hap-py: fix python3 compatibility
Date: Sat, 16 May 2026 21:18:08 +0000
Message-ID: <521099.patch.17d6f0757eb6@nixpkgs.nixlore.dev>
In-Reply-To: <521099@nixpkgs.nixlore.dev>
References: <521099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521099/commits/17d6f0757eb6211f17ec5b442dde43443310d4a8
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipes is no longer supported in python3 and require
a change of imports.
---
 pkgs/by-name/ha/hap-py/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
index cba65d18d0ef..01bbb72a7572 100644
--- a/pkgs/by-name/ha/hap-py/package.nix
+++ b/pkgs/by-name/ha/hap-py/package.nix
@@ -67,6 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Insert missing include for uint64_t
     sed -i '/#include <vector>/a #include <cstdint>' src/c++/include/helpers/Roc.hh
+
+    # pipes module was removed in Python 3.13; shlex.quote is the replacement
+    find src/python -name "*.py" -exec sed -i \
+      -e 's/import pipes/import shlex/' \
+      -e 's/pipes\.quote/shlex.quote/g' {} \;
   '';
 
   patches = [
