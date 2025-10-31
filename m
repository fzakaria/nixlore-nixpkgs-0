From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] libxlsxwriter: build shared libraries
Date: Fri, 31 Oct 2025 14:29:37 +0000
Message-ID: <457259.patch.58072cd2d6d2@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/58072cd2d6d229d38fae343bc8d0768275346d23
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index ecf8da9b4f93..bb27c39e9632 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_SYSTEM_MINIZIP=ON"
     "-DUSE_OPENSSL_MD5=ON"
     "-DUSE_DTOA_LIBRARY=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
   ];
 
