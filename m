From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bencode: drop
Date: Thu, 09 Apr 2026 19:24:19 +0000
Message-ID: <508406.patch.95c54463b815@nixpkgs.nixlore.dev>
In-Reply-To: <508406@nixpkgs.nixlore.dev>
References: <508406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508406/commits/95c54463b815be494caf991364eb596540c3c9a8
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bencode/package.nix | 58 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/be/bencode/package.nix

diff --git a/pkgs/by-name/be/bencode/package.nix b/pkgs/by-name/be/bencode/package.nix
deleted file mode 100644
index c4f66b92cd8c..000000000000
--- a/pkgs/by-name/be/bencode/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  catch2,
-  cmake,
-  expected-lite,
-  fmt,
-  gsl-lite,
-  ninja,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bencode";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "fbdtemme";
-    repo = "bencode";
-    rev = finalAttrs.version;
-    hash = "sha256-zpxvADZfYTUdlNLMZJSCanPL40EGl9BBCxR7oDhvOTw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    catch2
-    expected-lite
-    fmt
-    gsl-lite
-  ];
-
-  postPatch = ''
-    # Disable a test that requires an internet connection.
-    substituteInPlace tests/CMakeLists.txt \
-      --replace "add_subdirectory(cmake_fetch_content)" ""
-  '';
-
-  doCheck = true;
-
-  postInstall = ''
-    rm -rf $out/lib64
-  '';
-
-  meta = {
-    description = "Header-only C++20 bencode serialization/deserialization library";
-    homepage = "https://github.com/fbdtemme/bencode";
-    changelog = "https://github.com/fbdtemme/bencode/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    # Broken because the default stdenv on these targets doesn't support C++20.
-    broken = with stdenv; isDarwin || (isLinux && isAarch64);
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76007cb15d3c..d2993c83efa6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -372,6 +372,7 @@ mapAliases {
   belcard = throw "'belcard' has been moved to 'linphonePackages.belcard'"; # Added 2025-09-20
   belle-sip = throw "'belle-sip' has been moved to 'linphonePackages.belle-sip'"; # Added 2025-09-20
   belr = throw "'belr' has been moved to 'linphonePackages.belr'"; # Added 2025-09-20
+  bencode = throw "'bencode' has been removed because it is unmaintained upstream"; # Added 2026-04-09
   bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   bfr = throw "bfr has been removed, did not update since 2004, fails to build on gcc-15, no homepage"; # Added 2026-01-28
   bindle = throw "bindle has been removed since it is vulnerable to CVE-2025-62518 and upstream has been archived"; # Added 2025-10-24
