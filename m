From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-overhead: init at 1.1.4
Date: Fri, 24 Apr 2026 20:30:31 +0000
Message-ID: <513173.patch.55ac1655ba4a@nixpkgs.nixlore.dev>
In-Reply-To: <513173@nixpkgs.nixlore.dev>
References: <513173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513173/commits/55ac1655ba4a2e844af4cf4ec8f09c1297004c96
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pa/parallel-overhead/package.nix | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/pa/parallel-overhead/package.nix

diff --git a/pkgs/by-name/pa/parallel-overhead/package.nix b/pkgs/by-name/pa/parallel-overhead/package.nix
new file mode 100644
index 000000000000..fce05c49e957
--- /dev/null
+++ b/pkgs/by-name/pa/parallel-overhead/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  SDL2,
+  libGL,
+  fetchpatch,
+  help2man,
+  sfxr-qt,
+  lmms,
+  desktop-file-utils,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "parallel-overhead";
+  version = "1.1.4";
+
+  src = fetchFromCodeberg {
+    owner = "Huitsi";
+    repo = "ParallelOverhead";
+    tag = finalAttrs.version;
+    hash = "sha256-jWjFT0Je+G/WtXIwOrDDt2/fBjRe4LC+DDODypfBq50=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-gcc15.patch";
+      url = "https://codeberg.org/Huitsi/ParallelOverhead/commit/1379f48d793807278eb954e93218021a9cdf8099.patch";
+      hash = "sha256-mdHZsPBGPY3BwVsM/oUr6j3ccolLbeFvj2u8TxUGSFU=";
+    })
+    (fetchpatch {
+      name = "fix-hardening-error.patch";
+      url = "https://codeberg.org/Huitsi/ParallelOverhead/commit/dc5cf737235757e7bf90ed5dab37473b71655b13.patch";
+      hash = "sha256-yAicPkLXkt8jTbw7Hd6V2l4oIKScUFe4XLYhOlocuSU=";
+    })
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    help2man
+    sfxr-qt
+    lmms
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    SDL2
+    libGL
+  ];
+
+  makeFlags = [
+    "version=${finalAttrs.version}"
+    "prefix=${placeholder "out"}"
+    "bindir=$(exec_prefix)/bin"
+  ];
+
+  meta = {
+    description = "Endless runner game";
+    homepage = "https://huitsi.net/#ParallelOverhead";
+    license = with lib.licenses; [
+      mit
+
+      # Music
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    mainProgram = "parallel_overhead";
+    platforms = lib.platforms.linux;
+  };
+})
