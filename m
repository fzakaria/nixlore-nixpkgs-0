From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kibernetyk-mono: init at 1.0.1
Date: Mon, 26 Oct 2026 18:13:05 +0000
Message-ID: <579323.patch.4f9d58ece18d@nixpkgs.nixlore.dev>
In-Reply-To: <579323@nixpkgs.nixlore.dev>
References: <579323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579323/commits/4f9d58ece18d58d3d1148ade41417fd81d1970df
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kibernetyk-mono/package.nix | 29 +++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ki/kibernetyk-mono/package.nix

diff --git a/pkgs/by-name/ki/kibernetyk-mono/package.nix b/pkgs/by-name/ki/kibernetyk-mono/package.nix
new file mode 100644
index 000000000000..5ae1ba76056f
--- /dev/null
+++ b/pkgs/by-name/ki/kibernetyk-mono/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kibernetyk-mono";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/PavloKilko/KibernetykMono/releases/download/v${finalAttrs.version}/KibernetykMono-v${finalAttrs.version}.zip";
+    hash = "sha256-RhFtMGg/vqyVvz4Mk5iEoTjhooyAfNcYvKSn1KnROBk=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Geometric monospace typeface inspired by the Ukrainian Cybernetics School";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ nielmin ];
+    homepage = "https://github.com/PavloKilko/KibernetykMono";
+  };
+})
