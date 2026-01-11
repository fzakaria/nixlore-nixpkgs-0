From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.onnxruntime: fix build by disabling fortify hardening
Date: Sun, 11 Jan 2026 20:05:59 +0000
Message-ID: <479128.patch.162ed56ac192@nixpkgs.nixlore.dev>
In-Reply-To: <479128@nixpkgs.nixlore.dev>
References: <479128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479128/commits/162ed56ac192d9f652570e94ebed799cc992317d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error:
/nix/store/maa6d7kbflymf5ha1gs3553kvjwkwadn-fortify-headers-1.1alpine3/include/stdio.h: In function ‘__to_xstring.constprop’:
/nix/store/maa6d7kbflymf5ha1gs3553kvjwkwadn-fortify-headers-1.1alpine3/include/stdio.h:80:28: error: inlining failed in call to ‘always_inline’ ‘vsnprintf’: function body can be over>
   80 | _FORTIFY_FN(vsnprintf) int vsnprintf(char * _FORTIFY_POS0 __s, size_t __n,
      |                            ^
/nix/store/2brj57bzn4npbfb20qh4pi32arw1jg99-gcc-15.2.0/include/c++/15.2.0/ext/string_conversions.h:115:32: note: called from here
  115 |       const int __len = __convf(__s, __n, __fmt, __args);
      |                                ^
---
 pkgs/by-name/on/onnxruntime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index bd9e9242239b..957cd58a6804 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -296,6 +296,7 @@ effectiveStdenv.mkDerivation rec {
   hardeningEnable = lib.optionals (effectiveStdenv.hostPlatform.system == "loongarch64-linux") [
     "nostrictaliasing"
   ];
+  hardeningDisable = lib.optional effectiveStdenv.hostPlatform.isMusl "fortify";
 
   postPatch = ''
     substituteInPlace cmake/libonnxruntime.pc.cmake.in \
