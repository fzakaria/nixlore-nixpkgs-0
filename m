From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feather: build abseil-cpp with c++17
Date: Thu, 01 Oct 2026 11:33:00 +0000
Message-ID: <568993.patch.bb088f70c4ab@nixpkgs.nixlore.dev>
In-Reply-To: <568993@nixpkgs.nixlore.dev>
References: <568993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568993/commits/bb088f70c4ab71746b6cdbac2fb8607721611a19
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
index b9470d2be3c7..9c1873c34f9c 100644
--- a/pkgs/by-name/fe/feather/package.nix
+++ b/pkgs/by-name/fe/feather/package.nix
@@ -1,9 +1,9 @@
 {
+  abseil-cpp,
   bc-ur,
   boost186,
   cmake,
   fetchFromGitHub,
-  fetchpatch2,
   hidapi,
   lib,
   libsodium,
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    (abseil-cpp.override { cxxStandard = "17"; })
     bc-ur
     boost186
     hidapi
