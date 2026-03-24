From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvsneslib: fix build
Date: Tue, 24 Mar 2026 00:31:33 +0000
Message-ID: <502877.patch.81d08b43d36e@nixpkgs.nixlore.dev>
In-Reply-To: <502877@nixpkgs.nixlore.dev>
References: <502877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502877/commits/81d08b43d36e0abb6f46f62837a344800c6384c6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvsneslib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
index e2501bc76f43..c085a142ef61 100644
--- a/pkgs/by-name/pv/pvsneslib/package.nix
+++ b/pkgs/by-name/pv/pvsneslib/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
 
   postPatch = ''
+    substituteInPlace compiler/wla-dx/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+
     substituteInPlace tools/816-opt/Makefile \
       --replace-fail 'LDFLAGS := -lpthread' 'LDFLAGS :=' \
       --replace-fail 'LDFLAGS := -pthread' 'LDFLAGS += -pthread' \
