From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tarantool: remove with lib
Date: Wed, 10 Sep 2025 15:01:59 +0000
Message-ID: <441797.patch.90c943be35ec@nixpkgs.nixlore.dev>
In-Reply-To: <441797@nixpkgs.nixlore.dev>
References: <441797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441797/commits/90c943be35ec0e71631115f7b63fbdb77a31a10e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarantool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tarantool/package.nix b/pkgs/by-name/ta/tarantool/package.nix
index 52dbb70b3387..33e5e3cd7386 100644
--- a/pkgs/by-name/ta/tarantool/package.nix
+++ b/pkgs/by-name/ta/tarantool/package.nix
@@ -66,11 +66,11 @@ stdenv.mkDerivation rec {
     "-DTARANTOOL_VERSION=${version}.builtByNix" # expects the commit hash as well
   ];
 
-  meta = with lib; {
+  meta = {
     description = "In-memory computing platform consisting of a database and an application server";
     homepage = "https://www.tarantool.io/";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     mainProgram = "tarantool";
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with lib.maintainers; [ dit7ya ];
   };
 }
