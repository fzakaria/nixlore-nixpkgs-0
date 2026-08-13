From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4ti2: enable strictDeps, structuredAttrs, parallel builds
Date: Thu, 13 Aug 2026 22:21:40 +0000
Message-ID: <552454.patch.2c1a629c05a8@nixpkgs.nixlore.dev>
In-Reply-To: <552454@nixpkgs.nixlore.dev>
References: <552454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552454/commits/2c1a629c05a8286ae0669702bc4d1c63424669c3
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4ti2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
index 989042f52e41..5a5a29ddc3ba 100644
--- a/pkgs/by-name/_4/_4ti2/package.nix
+++ b/pkgs/by-name/_4/_4ti2/package.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "4ti2";
   version = "1.6.15";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "4ti2";
     repo = "4ti2";
@@ -34,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
   ];
 
+  enableParallelBuilding = true;
+
   installFlags = [ "install-exec" ];
 
   meta = {
