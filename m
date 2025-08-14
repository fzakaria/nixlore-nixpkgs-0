From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt: 1.3.1-unstable-2024-07-16 -> 1.3.2
Date: Thu, 14 Aug 2025 02:08:42 +0000
Message-ID: <433537.patch.7ee993b1d455@nixpkgs.nixlore.dev>
In-Reply-To: <433537@nixpkgs.nixlore.dev>
References: <433537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433537/commits/7ee993b1d4557bfc0029300ac3db1635c1127e32
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dt/dt/package.nix b/pkgs/by-name/dt/dt/package.nix
index aaa9070bf69b..6b720cf2c936 100644
--- a/pkgs/by-name/dt/dt/package.nix
+++ b/pkgs/by-name/dt/dt/package.nix
@@ -3,21 +3,23 @@
   stdenv,
   fetchFromGitHub,
   testers,
-  zig_0_12,
+  zig_0_14,
 }:
-
+let
+  zig = zig_0_14;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dt";
-  version = "1.3.1-unstable-2024-07-16";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "so-dang-cool";
     repo = "dt";
-    rev = "0d16ca2867131e99a93a412231465cf68f2e594f";
-    hash = "sha256-pfTlOMJpOPbXZaJJvOKDUyCZxFHNLRRUteJFWT9IKOU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D80Ld5nBrTM8PLUz3SFWMiWTXvbd4EnpzNVRft59r2M=";
   };
 
-  nativeBuildInputs = [ zig_0_12.hook ];
+  nativeBuildInputs = [ zig.hook ];
 
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
@@ -37,8 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       In short, dt is intended to be generally useful, with zero pretense of
       elegance.
     '';
-    # TODO: uncomment when dt pushes a new release
-    # changelog = "https://github.com/so-dang-cool/dt/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/so-dang-cool/dt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ booniepepper ];
     platforms = lib.platforms.unix;
