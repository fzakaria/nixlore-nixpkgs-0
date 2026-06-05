From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forkunion: init at 2.3.1
Date: Fri, 05 Jun 2026 11:50:26 +0000
Message-ID: <528372.patch.ef281cefe442@nixpkgs.nixlore.dev>
In-Reply-To: <528372@nixpkgs.nixlore.dev>
References: <528372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528372/commits/ef281cefe442b6a51332ca80d6b9770b22ec67a4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forkunion/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fo/forkunion/package.nix

diff --git a/pkgs/by-name/fo/forkunion/package.nix b/pkgs/by-name/fo/forkunion/package.nix
new file mode 100644
index 000000000000..992b2c67ab96
--- /dev/null
+++ b/pkgs/by-name/fo/forkunion/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  cmake,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "forkunion";
+  version = "2.3.1";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ashvardanian";
+    repo = "ForkUnion";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ikDhf5aDCjUJ94lOC0m1Z43q92vyzEfSNdSO25Irv1o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    changelog = "https://github.com/ashvardanian/ForkUnion/releases/tag/${finalAttrs.src.tag}";
+    description = "Lower-latency OpenMP-style minimalistic scoped thread-pool designed for 'Fork-Join' parallelism in Rust and C++, avoiding memory allocations, mutexes, CAS-primitives, and false-sharing on the hot path";
+    homepage = "https://github.com/ashvardanian/ForkUnion";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
