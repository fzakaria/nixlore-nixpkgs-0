From: "Bronek Kozicki" <brok@incorrekt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfn: init at 0.1.0
Date: Sat, 29 Aug 2026 15:29:39 +0000
Message-ID: <557728.patch.f3ac9dcd81f6@nixpkgs.nixlore.dev>
In-Reply-To: <557728@nixpkgs.nixlore.dev>
References: <557728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557728/commits/f3ac9dcd81f66cf285233031a71f0d74ce10cd80
X-GitHub-Login: Bronek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5
---
 pkgs/by-name/li/libfn/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/libfn/package.nix

diff --git a/pkgs/by-name/li/libfn/package.nix b/pkgs/by-name/li/libfn/package.nix
new file mode 100644
index 000000000000..bd00e4837d13
--- /dev/null
+++ b/pkgs/by-name/li/libfn/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  catch2_3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfn";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "libfn";
+    repo = "functional";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T4pKqLXo3kaCCEwXpVkXrCGRFdperBJsKW6meqIf+Xs=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  checkInputs = [ catch2_3 ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DISABLE_FETCH_CONTENT" true)
+    (lib.cmakeBool "DISABLE_CCACHE_DETECTION" true)
+    (lib.cmakeBool "LIBFN_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Functional programming in C++ using monadic composition";
+    homepage = "https://libfn.org";
+    changelog = "https://github.com/libfn/functional/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ bronek ];
+    platforms = lib.platforms.unix;
+  };
+})
