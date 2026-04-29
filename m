From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] memtailor: init at 1.3
Date: Wed, 29 Apr 2026 22:19:22 +0000
Message-ID: <514876.patch.a513b83ffc07@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876/commits/a513b83ffc07a6cfef861cc71932c9646d12b36f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtailor/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/me/memtailor/package.nix

diff --git a/pkgs/by-name/me/memtailor/package.nix b/pkgs/by-name/me/memtailor/package.nix
new file mode 100644
index 000000000000..11fba610ce69
--- /dev/null
+++ b/pkgs/by-name/me/memtailor/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  autoreconfHook,
+  gtest,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "memtailor";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "Macaulay2";
+    repo = "memtailor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x6z/BzU78od21l72ZAnX37UHHdyMHfJ6cjwJwNYOIcY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  configureFlags = [
+    (lib.withFeature finalAttrs.doCheck "gtest")
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "C++ library of special purpose memory allocators";
+    longDescription = ''
+      Memtailor is a C++ library of special purpose memory allocators. It
+      currently offers an arena allocator and a memory pool.
+
+      The main motivation to use a memtailor allocator is better and more
+      predictable performance than you get with new/delete. Sometimes a
+      memtailor allocator can also be more convenient due to the ability to
+      free many allocations at one time.
+    '';
+    homepage = "https://github.com/Macaulay2/memtailor";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ coolcuber ];
+  };
+})
