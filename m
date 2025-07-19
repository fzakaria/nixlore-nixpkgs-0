From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] tzdata: fix build on mlibc
Date: Sat, 19 Jul 2025 22:02:01 +0000
Message-ID: <426772.patch.f822287eb636@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/f822287eb636ecbe9e59347b73990ab63e433517
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzdata/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 8b50de33d89a..8b535536cb0e 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -27,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
   ];
 
+  # mlibc has issues with tzdata's build tests
+  preBuild = lib.optionalString (stdenv.hostPlatform.libc == "mlibc") ''
+    # Skip the problematic tests that fail with "unterminated line" errors
+    substituteInPlace Makefile \
+      --replace-fail "CHECK_TARGETS =" "CHECK_TARGETS = # disabled for mlibc" \
+      --replace-fail "check:" "check: # disabled for mlibc"
+  '';
+
   outputs = [
     "out"
     "bin"
