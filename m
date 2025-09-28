From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] civetweb: workaround CMake 4 compat
Date: Sun, 28 Sep 2025 19:57:05 +0000
Message-ID: <446986.patch.f9284ceeeb49@nixpkgs.nixlore.dev>
In-Reply-To: <446986@nixpkgs.nixlore.dev>
References: <446986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446986/commits/f9284ceeeb49836e1d5f1198cd89018283f724c0
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civetweb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
index 07c61d26a4e3..6736b11090e8 100644
--- a/pkgs/by-name/ci/civetweb/package.nix
+++ b/pkgs/by-name/ci/civetweb/package.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # [1] https://github.com/civetweb/civetweb/blob/cafd5f8fae3b859b7f8c29feb03ea075c7221497/CMakeLists.txt#L56
     "-DCIVETWEB_THREAD_STACK_SIZE=0"
+
+    # Workaround CMake 4 compat
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
   meta = {
