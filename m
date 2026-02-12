From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] lc3tools: move env variable(s) into env for structuredAttrs
Date: Thu, 12 Feb 2026 10:22:07 +0000
Message-ID: <489749.patch.3d2328c2e914@nixpkgs.nixlore.dev>
In-Reply-To: <489749@nixpkgs.nixlore.dev>
References: <489749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489749/commits/3d2328c2e914af81d157531c8f3aea8fa04e1df0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lc3tools/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lc/lc3tools/package.nix b/pkgs/by-name/lc/lc3tools/package.nix
index c9ef1484bb24..461a85ea2aea 100644
--- a/pkgs/by-name/lc/lc3tools/package.nix
+++ b/pkgs/by-name/lc/lc3tools/package.nix
@@ -41,10 +41,12 @@ stdenv.mkDerivation {
     readline
   ];
 
-  # lumetta published this a while ago but handrolled his configure
-  # jank in the original packaging makes this necessary:
-  LIBS = "${flex}/lib:${ncurses}/lib:${readline}/lib";
-  INCLUDES = "${flex}/include:${ncurses}/include:${readline}/include";
+  env = {
+    # lumetta published this a while ago but handrolled his configure
+    # jank in the original packaging makes this necessary:
+    LIBS = "${flex}/lib:${ncurses}/lib:${readline}/lib";
+    INCLUDES = "${flex}/include:${ncurses}/include:${readline}/include";
+  };
 
   # it doesn't take `--prefix`
   prefixKey = "--installdir ";
