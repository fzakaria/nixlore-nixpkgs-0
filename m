From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coal: fix build with boost 1.89
Date: Sat, 21 Feb 2026 00:51:45 +0000
Message-ID: <492633.patch.eb953e23722c@nixpkgs.nixlore.dev>
In-Reply-To: <492633@nixpkgs.nixlore.dev>
References: <492633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492633/commits/eb953e23722cf5a10d87e9a1b7aaf409488689d7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding `boost_system` fails because the stub compiled library of
Boost.System, which has been a header-only library since 1.69, was
removed in 1.89 [1].

[1] https://www.boost.org/releases/1.89.0/
---
 pkgs/development/python-modules/coal/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/coal/default.nix b/pkgs/development/python-modules/coal/default.nix
index 28a7e1642d4f..30bd354bbdcc 100644
--- a/pkgs/development/python-modules/coal/default.nix
+++ b/pkgs/development/python-modules/coal/default.nix
@@ -17,6 +17,17 @@ toPythonModule (
   coal.overrideAttrs (super: {
     pname = "py-${super.pname}";
 
+    # Finding `boost_system` fails because the stub compiled library of
+    # Boost.System, which has been a header-only library since 1.69, was
+    # removed in 1.89.
+    # See https://www.boost.org/releases/1.89.0/ for details.
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          "find_package(Boost REQUIRED COMPONENTS system)" \
+          "find_package(Boost REQUIRED OPTIONAL_COMPONENTS system)"
+    '';
+
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
       (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
