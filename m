From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronosnet: fix sources hash and build
Date: Fri, 23 Jan 2026 11:59:19 +0000
Message-ID: <483046.patch.6df44a09c88e@nixpkgs.nixlore.dev>
In-Reply-To: <483046@nixpkgs.nixlore.dev>
References: <483046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483046/commits/6df44a09c88e67356841dbc374daed0ad7d0363c
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the archive with sources has changed and custom cache builders fail with hash mismatch error.
Also, it looks like with new sources there is a problem with automake cannot find ltmain.sh in the expected location
---
 pkgs/by-name/kr/kronosnet/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kronosnet/package.nix b/pkgs/by-name/kr/kronosnet/package.nix
index 8136a95f561e..7dfb1fa649c2 100644
--- a/pkgs/by-name/kr/kronosnet/package.nix
+++ b/pkgs/by-name/kr/kronosnet/package.nix
@@ -27,9 +27,19 @@ stdenv.mkDerivation rec {
     owner = "kronosnet";
     repo = "kronosnet";
     rev = "v${version}";
-    sha256 = "sha256-g2AgVAFEmRlMaqH7uRabSNJP0ehUQ6Iws4LT2iB8kTA=";
+    sha256 = "sha256-6W8b5M97L1KxissLJej67v1+OhB7Pm+qLDSpjp8PF4c=";
   };
 
+  # Fix autoreconf issue: libtool puts ltmain.sh in ../../ but automake expects ./
+  preAutorreconf = ''
+    # Run libtollize first to generate ltmain.sh in the correct location
+    libtoolize --copy --force --install
+    # Now copy ltmain.sh to where automake expects it
+    if [ -f ../../ltmain.sh ]; then
+      cp ../../ltmain.sh ./ltmain.sh
+    fi
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
