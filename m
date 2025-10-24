From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yaml-cpp_0_3: init at 0.3.0
Date: Fri, 24 Oct 2025 18:39:38 +0000
Message-ID: <455325.patch.e432b0f27e3e@nixpkgs.nixlore.dev>
In-Reply-To: <455325@nixpkgs.nixlore.dev>
References: <455325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455325/commits/e432b0f27e3e66b9ff297c72cd973843b9ab90c5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-cpp_0_3/package.nix | 46 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 -
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ya/yaml-cpp_0_3/package.nix

diff --git a/pkgs/by-name/ya/yaml-cpp_0_3/package.nix b/pkgs/by-name/ya/yaml-cpp_0_3/package.nix
new file mode 100644
index 000000000000..f2a710c5cdbb
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-cpp_0_3/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yaml-cpp_0_3";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "jbeder";
+    repo = "yaml-cpp";
+    rev = "release-${version}";
+    hash = "sha256-pmgcULTXhl83+Wc8ZsGebnJ1t0XybHhUEJxDnEZE5x8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DYAML_CPP_BUILD_TOOLS=${lib.boolToString doCheck}"
+    "-DBUILD_SHARED_LIBS=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)" \
+      --replace-fail "cmake_policy(SET CMP0015 OLD)" "cmake_policy(SET CMP0015 NEW)" \
+      --replace-fail "cmake_policy(SET CMP0012 OLD)" "cmake_policy(SET CMP0012 NEW)"
+  '';
+
+  meta = with lib; {
+    description = "YAML parser and emitter for C++";
+    homepage = "https://github.com/jbeder/yaml-cpp";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ iedame ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc6dc101c845..9044a21d04a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2868,7 +2868,6 @@ mapAliases {
   ### Y ###
 
   yacc = throw "'yacc' has been renamed to/replaced by 'bison'"; # Converted to throw 2024-10-17
-  yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
   yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained, and used deprecated Node and Electron versions"; # Added 2024-12-13
   yafaray-core = libyafaray; # Added 2022-09-23
   yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
