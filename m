From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jarowinkler-cpp: drop
Date: Fri, 16 Jan 2026 03:12:14 +0000
Message-ID: <480572.patch.5fa403a6846d@nixpkgs.nixlore.dev>
In-Reply-To: <480572@nixpkgs.nixlore.dev>
References: <480572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480572/commits/5fa403a6846db33f48fd691cc41b31d1b6d45252
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jarowinkler-cpp/package.nix | 42 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/ja/jarowinkler-cpp/package.nix

diff --git a/pkgs/by-name/ja/jarowinkler-cpp/package.nix b/pkgs/by-name/ja/jarowinkler-cpp/package.nix
deleted file mode 100644
index 80333b4dd390..000000000000
--- a/pkgs/by-name/ja/jarowinkler-cpp/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  catch2_3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jarowinkler-cpp";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "maxbachmann";
-    repo = "jarowinkler-cpp";
-    rev = "v${version}";
-    hash = "sha256-GuwDSCYTfSwqTnzZSft3ufVSKL7255lVvbJhBxKxjJw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = lib.optionals doCheck [
-    "-DJARO_WINKLER_BUILD_TESTING=ON"
-  ];
-
-  nativeCheckInputs = [
-    catch2_3
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Fast Jaro and Jaro-Winkler distance";
-    homepage = "https://github.com/maxbachmann/jarowinkler-cpp";
-    changelog = "https://github.com/maxbachmann/jarowinkler-cpp/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd9ba3ff6253..0d6394d834bc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -808,6 +808,7 @@ mapAliases {
   jami-client = throw "'jami-client' has been renamed to/replaced by 'jami'"; # Converted to throw 2025-10-27
   jami-client-qt = throw "'jami-client-qt' has been renamed to/replaced by 'jami-client'"; # Converted to throw 2025-10-27
   jami-daemon = throw "'jami-daemon' has been renamed to/replaced by 'jami.daemon'"; # Converted to throw 2025-10-27
+  jarowinkler-cpp = throw "'jarowinkler-cpp' has been removed because it was deprecated and archived upstream. Consider using 'rapidfuzz-cpp' instead"; # Added 2026-01-15
   jdk23 = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk23_headless = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
