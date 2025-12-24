From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figtree: init at 2.0.3
Date: Wed, 24 Dec 2025 18:08:24 +0000
Message-ID: <473902.patch.6c40295729e8@nixpkgs.nixlore.dev>
In-Reply-To: <473902@nixpkgs.nixlore.dev>
References: <473902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473902/commits/6c40295729e8da7365c219b1070091bf59800280
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figtree/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fi/figtree/package.nix

diff --git a/pkgs/by-name/fi/figtree/package.nix b/pkgs/by-name/fi/figtree/package.nix
new file mode 100644
index 000000000000..0b4832de37d4
--- /dev/null
+++ b/pkgs/by-name/fi/figtree/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "figtree";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "erikdkennedy";
+    repo = "figtree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-owzoM0zfKYxLJCQbL1eUE0cdSLVmm+QNRUGxbsNJ37I=";
+  };
+
+  sourceRoot = "fonts";
+
+  setSourceRoot = "sourceRoot=$(pwd)";
+
+  installPhase = ''
+    runHook preInstall
+    find . -type f -iname '*.ttf' | while read f; do
+      d="$out/share/fonts/truetype/figtree/$(basename "$f")"
+      install -Dm644 -D "$f" "$d"
+    done
+    find . -type f -iname '*.otf' | while read f; do
+      d="$out/share/fonts/opentype/figtree/$(basename "$f")"
+      install -Dm644 -D "$f" "$d"
+    done
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/erikdkennedy/figtree";
+    description = "Simple and friendly geometric sans serif font";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mrcjkb ];
+    license = lib.licenses.ofl;
+  };
+})
