From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbinio: init at 1.5-unstable-2026-07-26
Date: Mon, 30 Nov 2026 12:34:27 +0000
Message-ID: <595539.patch.6faf0c6a70aa@nixpkgs.nixlore.dev>
In-Reply-To: <595539@nixpkgs.nixlore.dev>
References: <595539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595539/commits/6faf0c6a70aaec26488aefa4034ed456140f37ea
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbinio/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libbinio/package.nix

diff --git a/pkgs/by-name/li/libbinio/package.nix b/pkgs/by-name/li/libbinio/package.nix
new file mode 100644
index 000000000000..df9d06118bb1
--- /dev/null
+++ b/pkgs/by-name/li/libbinio/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  texinfo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbinio";
+  version = "1.5-unstable-2026-07-26";
+
+  src = fetchFromGitHub {
+    owner = "adplug";
+    repo = "libbinio";
+    rev = "3baed731da6b44883c6820132fb1d2a44abc0939";
+    hash = "sha256-3qIw1wueRqNVdC8BFnlyYCoDs39L+Phdy9JX68FD1Tc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    texinfo
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "info"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Platform-independent way to access binary data streams in C++";
+    homepage = "https://github.com/adplug/libbinio";
+    mainProgram = "libbinio";
+    platforms = lib.platforms.unix;
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
