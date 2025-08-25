From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensaml-cpp: drop
Date: Mon, 25 Aug 2025 02:35:21 +0000
Message-ID: <436648.patch.d00fcb2ee33e@nixpkgs.nixlore.dev>
In-Reply-To: <436648@nixpkgs.nixlore.dev>
References: <436648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436648/commits/d00fcb2ee33eff8e33c90f48b78c297d7be8be59
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed, and there is no maintainer. Since opensaml-cpp has reached its end of life, it is difficult to maintain and should be removed.
---
 pkgs/by-name/op/opensaml-cpp/package.nix | 54 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/op/opensaml-cpp/package.nix

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
deleted file mode 100644
index 6bbe4f57d718..000000000000
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  pkg-config,
-  boost,
-  openssl,
-  log4shib,
-  xercesc,
-  xml-security-c,
-  xml-tooling-c,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opensaml-cpp";
-  version = "3.0.1";
-
-  src = fetchgit {
-    url = "https://git.shibboleth.net/git/cpp-opensaml.git";
-    rev = version;
-    sha256 = "0ms3sqmwqkrqb92d7jy2hqwnz5yd7cbrz73n321jik0jilrwl5w8";
-  };
-
-  buildInputs = [
-    boost
-    openssl
-    log4shib
-    xercesc
-    xml-security-c
-    xml-tooling-c
-    zlib
-  ];
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  configureFlags = [ "--with-xmltooling=${xml-tooling-c}" ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://shibboleth.net/products/opensaml-cpp.html";
-    description = "Low-level library written in C++ that provides support for producing and consuming SAML messages";
-    mainProgram = "samlsign";
-    platforms = platforms.unix;
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..70fd7fa7eacd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1751,6 +1751,7 @@ mapAliases {
   openlens = throw "Lens Closed its source code, package obsolete/stale - consider lens as replacement"; # Added 2024-09-04
   openlp = throw "openlp has been removed for now because the outdated version depended on insecure and removed packages and it needs help to upgrade and maintain it; see https://github.com/NixOS/nixpkgs/pull/314882"; # Added 2024-07-29
   openmpt123 = throw "'openmpt123' has been renamed to/replaced by 'libopenmpt'"; # Converted to throw 2024-10-17
+  opensaml-cpp = throw "opensaml-cpp has been removed, as it was broken"; # Added 2025-08-25
   opensmtpd-extras = throw "opensmtpd-extras has been removed in favor of separate opensmtpd-table-* packages"; # Added 2025-01-26
   openssl_3_0 = openssl_3; # Added 2022-06-27
   opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
