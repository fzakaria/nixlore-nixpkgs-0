From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] expat: fix build for WASI
Date: Mon, 26 Oct 2026 08:09:44 +0000
Message-ID: <579118.patch.0d88cec3dfbd@nixpkgs.nixlore.dev>
In-Reply-To: <579118@nixpkgs.nixlore.dev>
References: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118/commits/0d88cec3dfbda471ae33bf36957817f36dbf5896
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests include a benchmark that uses `clock`, which WASI does not have. Thus do not build the tests for WASI.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/ex/expat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 1f36d37af710..3eb056caf628 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  configureFlags = lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
+  configureFlags =
+    lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic"
+    # The benchmark in the tests uses `clock`, which WASI does not have.
+    ++ lib.optional stdenv.hostPlatform.isWasi "--without-tests";
 
   outputMan = "dev"; # tiny page for a dev tool
 
