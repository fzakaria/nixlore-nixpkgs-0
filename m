From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 09:00:12 +0000
Message-ID: <480960.patch.77884b9c1b88@nixpkgs.nixlore.dev>
In-Reply-To: <480960@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960/commits/77884b9c1b8850ac081a9ca9759c5c84064c3a35
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails:

    $ nix-instantiate -A python3Packages.raylib-python-cffi.tests
    error:
       … from call site
         at pkgs/development/python-modules/raylib-python-cffi/default.nix:52:20:
           51|
           52|   passthru.tests = import ./passthru-tests.nix {
             |                    ^
           53|     inherit writers;

       error: function 'anonymous lambda' called without required argument 'src'
       at pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix:1:1:
            1| {
             | ^
            2|   src,
---
 .../python-modules/raylib-python-cffi/passthru-tests.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
index 589f01641271..20934ec45ad4 100644
--- a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
+++ b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
@@ -1,9 +1,9 @@
 {
-  src,
   raylib-python-cffi,
   writers,
 }:
 let
+  src = raylib-python-cffi.src;
   writeTest =
     name: path:
     writers.writePython3Bin name {
