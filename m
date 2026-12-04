From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciftilib: unbreak on darwin
Date: Fri, 04 Dec 2026 05:14:02 +0000
Message-ID: <597342.patch.16730509e332@nixpkgs.nixlore.dev>
In-Reply-To: <597342@nixpkgs.nixlore.dev>
References: <597342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597342/commits/16730509e3328919513cac97801ff8a77a6fbaf2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/ci/ciftilib/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/ciftilib/package.nix b/pkgs/by-name/ci/ciftilib/package.nix
index 8519e82b46e1..235bf2e7ffd9 100644
--- a/pkgs/by-name/ci/ciftilib/package.nix
+++ b/pkgs/by-name/ci/ciftilib/package.nix
@@ -36,7 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
   # error: 'class boost::filesystem::path' has no member named 'normalize', resp.
   env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3 -UCIFTILIB_BOOST_NO_CANONICAL";
 
-  doCheck = true;
+  # In the Darwin sandbox, glib's g_utf8_collate always returns 0,
+  # breaking Glib::ustring comparisons during CTest XML parsing.
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
@@ -52,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for reading and writing CIFTI files";
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     license = lib.licenses.bsd2;
   };
 })
