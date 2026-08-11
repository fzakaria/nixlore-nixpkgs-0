From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzip2: enable structuredAttrs, use hash
Date: Tue, 11 Aug 2026 12:15:12 +0000
Message-ID: <551469.patch.3e0d58d43e7d@nixpkgs.nixlore.dev>
In-Reply-To: <551469@nixpkgs.nixlore.dev>
References: <551469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551469/commits/3e0d58d43e7d8e1338edf859e56fa10108164f83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/bzip2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 11d964fd2f06..9390483da1eb 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (
 
     src = fetchurl {
       url = "https://sourceware.org/pub/bzip2/bzip2-${version}.tar.gz";
-      sha256 = "sha256-q1oDF27hBtPw+pDjgdpHjdrkBZGBU8yiSOaCzQxKImk=";
+      hash = "sha256-q1oDF27hBtPw+pDjgdpHjdrkBZGBU8yiSOaCzQxKImk=";
     };
 
     patchFlags = [ "-p0" ];
@@ -74,6 +74,8 @@ stdenv.mkDerivation (
 
     passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+    __structuredAttrs = true;
+
     meta = {
       description = "High-quality data compression program";
       homepage = "https://www.sourceware.org/bzip2";
