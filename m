From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nh: modernize, use cargo-nextest for tests
Date: Sat, 24 Oct 2026 18:06:29 +0000
Message-ID: <578415.patch.73bfc1204d58@nixpkgs.nixlore.dev>
In-Reply-To: <578415@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415/commits/73bfc1204d58137f1b28efecb755536763ad1b61
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 96b2b53e7c71..c4ee467720c7 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -48,6 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # if added to nativeCheckInputs. We must manually disable the tests that
   # *require* it, because they will fail when sudo is missing.
   nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ sudo ];
+
+  useNextest = true;
+
   checkFlags = [
     # These do not work in Nix's sandbox
     "--skip"
@@ -116,13 +119,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  env = {
-    NH_REV = finalAttrs.src.tag;
-    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
-  };
+  env.NH_REV = finalAttrs.src.rev;
 
   meta = {
-    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Yet another nix cli helper";
     homepage = "https://github.com/nix-community/nh";
     license = lib.licenses.eupl12;
