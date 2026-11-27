From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dprint: skip failing test in darwin sandbox
Date: Fri, 27 Nov 2026 04:37:47 +0000
Message-ID: <593965.patch.8359b5a893fc@nixpkgs.nixlore.dev>
In-Reply-To: <593965@nixpkgs.nixlore.dev>
References: <593965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593965/commits/8359b5a893fcff107bba33c7eed5fd887e27b21f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 35be691ebd3b..db30041d73d6 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -63,6 +63,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # Require cargo is running
     "--skip=utils::process::test"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    # Fails in sandbox
+    "--skip=environment::real_environment::test::should_watch_files_that_may_not_exist"
   ];
 
   postInstall =
