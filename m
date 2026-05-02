From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] adaptagrams: init at 0-unstable-2025-10-28
Date: Sat, 02 May 2026 08:02:36 +0000
Message-ID: <515775.patch.202698fe2842@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775/commits/202698fe28429ec7f13a3f667e0abcd0fecc77ca
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptagrams/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ad/adaptagrams/package.nix

diff --git a/pkgs/by-name/ad/adaptagrams/package.nix b/pkgs/by-name/ad/adaptagrams/package.nix
new file mode 100644
index 000000000000..e838fd54d8e2
--- /dev/null
+++ b/pkgs/by-name/ad/adaptagrams/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  cairomm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "adaptagrams";
+  version = "0-unstable-2025-10-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mjwybrow";
+    repo = "adaptagrams";
+    rev = "840ebcff20dbba36ad03a2160edf7cbaf9859984";
+    hash = "sha256-7tzDOass0ea+6vnfyA/jl2k6VWHCMtkE2I/eTeCFiYQ=";
+  };
+
+  sourceRoot = "source/cola";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairomm
+  ];
+
+  meta = {
+    description = "Libraries for constraint-based layout and connector routing for diagrams.";
+    homepage = "https://github.com/mjwybrow/adaptagrams";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      wishstudio
+    ];
+    platforms = lib.platforms.all;
+  };
+})
