From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdma-core: fix Python discovery when cross compiling
Date: Sat, 10 Oct 2026 22:09:29 +0000
Message-ID: <572620.patch.9cb63511c69e@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620/commits/9cb63511c69ee832ae3a66a3e5043e1cdc4add2a
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying do discover python development files when cross-compling
aarch64-linux to armv7l-linux fails.

We fix this by explicitly setting the correct interpreter.
---
 pkgs/by-name/rd/rdma-core/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 5bdd7b631ae0..c84bde644666 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_RUNDIR=/run"
     "-DCMAKE_INSTALL_SHAREDSTATEDIR=/var/lib"
     "-DSYSUSERS_DIR=${placeholder "out"}/lib/sysusers.d"
+    (lib.cmakeFeature "Python_EXECUTABLE" python3.pythonOnBuildForHost.interpreter)
   ]
   ++ lib.optionals (!withManPages) [
     "-DNO_MAN_PAGES=1"
