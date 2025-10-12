From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lpcnet: fix build with cmake 4
Date: Sun, 12 Oct 2025 15:34:09 +0000
Message-ID: <451378.patch.c41d36b5b5e8@nixpkgs.nixlore.dev>
In-Reply-To: <451378@nixpkgs.nixlore.dev>
References: <451378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451378/commits/c41d36b5b5e898c89d7cfeb4c373f57e3bbaf12b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpcnet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lp/lpcnet/package.nix b/pkgs/by-name/lp/lpcnet/package.nix
index 75865e7abb69..8fd8f58bf052 100644
--- a/pkgs/by-name/lp/lpcnet/package.nix
+++ b/pkgs/by-name/lp/lpcnet/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
   doCheck = true;
   nativeCheckInputs = [
     # NOTE: From some reason, the tests pass without this on x86_64-linux, but
