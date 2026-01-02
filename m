From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dylib: init at 3.0.1
Date: Fri, 02 Jan 2026 01:33:18 +0000
Message-ID: <476097.patch.dd436857ed74@nixpkgs.nixlore.dev>
In-Reply-To: <476097@nixpkgs.nixlore.dev>
References: <476097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476097/commits/dd436857ed7440457529d510713014c5914e380b
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dylib/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/dy/dylib/package.nix

diff --git a/pkgs/by-name/dy/dylib/package.nix b/pkgs/by-name/dy/dylib/package.nix
new file mode 100644
index 000000000000..c53697d7712c
--- /dev/null
+++ b/pkgs/by-name/dy/dylib/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dylib";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "martin-olivier";
+    repo = "dylib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ub45d7KDcN0d/3CXgvyZoLQfHM72m1p4ggvF9ibR9No=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DDYLIB_BUILD_TESTS=OFF"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ cross-platform wrapper around dynamic loading of shared libraries";
+    homepage = "https://github.com/martin-olivier/dylib";
+    changelog = "https://github.com/martin-olivier/dylib/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ ZZBaron ];
+  };
+})
