From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zoneminder: 1.36.38 -> 1.36.39+git20260703_cfac136 + fix CVE-2026-102296
Date: Wed, 14 Oct 2026 20:53:45 +0000
Message-ID: <574141.patch.4660a12acbe0@nixpkgs.nixlore.dev>
In-Reply-To: <574141@nixpkgs.nixlore.dev>
References: <574141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574141/commits/4660a12acbe03ca8a5df03188c8158ac090f421b
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZoneMinder has quietly released version 1.36.39 under 1.36.x series to
fix a number of security fixes. However, because NixOS unstable/26.11
has already moved to 1.38.x series and 1.36.x is now under "best-effort
security fixes" [^1], this will likely be the last update I get to do
for 1.36.x in NixOS 26.05 before it goes EoL in Dec 2026. So I've
decided to go ahead and bring in the tip of `release-1.36` branch, which
contains a few more security fixes, without waiting for another release.

For "changelog", see:

https://github.com/ZoneMinder/zoneminder/compare/1.36.38...41b48ee145b4012d173759210bd46e9deca7b821

[^1]: https://github.com/ZoneMinder/zoneminder/blob/master/SECURITY.md

Not-cherry-picked-because: unstable has advanced to 1.38.x series
---
 pkgs/by-name/zo/zoneminder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index a2eb9719205e..363e61b3a3cf 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -83,13 +83,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "zoneminder";
-  version = "1.36.38";
+  version = "1.36.39+git20261015_41b48ee";
 
   src = fetchFromGitHub {
     owner = "ZoneMinder";
     repo = "zoneminder";
-    tag = version;
-    hash = "sha256-c/Q+h0ntJ4XUuvgrLSlWfue4GL4nGARgmXt0En334Y4=";
+    rev = "41b48ee145b4012d173759210bd46e9deca7b821";
+    hash = "sha256-+0PaB0PXgG0QS5Nc1MQSwF3cZkIFi038PahYZu7CjNY=";
     fetchSubmodules = true;
   };
 
