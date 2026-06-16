From: "Ghastrum" <dennis.malmin@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetch: init at 2.1.0
Date: Tue, 16 Jun 2026 12:18:46 +0000
Message-ID: <532310.patch.f73e79198fcd@nixpkgs.nixlore.dev>
In-Reply-To: <532310@nixpkgs.nixlore.dev>
References: <532310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532310/commits/f73e79198fcd9497f7ee48c604ab4f08d51db943
X-GitHub-Login: Ghastrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetch/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fe/fetch/package.nix

diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
new file mode 100644
index 000000000000..13e80e78d502
--- /dev/null
+++ b/pkgs/by-name/fe/fetch/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  # linux dependencies
+  makeWrapper,
+  fastfetch,
+  pciutils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fetch";
+  version = "2.1.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "areofyl";
+    repo = "fetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ixx7XJcY4ktcN/lUfjvFljvHIEO2ktOebeGgL0ulHg=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  nativeBuildInputs = [ makeWrapper ];
+  postInstall = ''
+    wrapProgram $out/bin/fetch \
+    --prefix PATH : ${
+      lib.makeBinPath [
+        fastfetch
+        pciutils
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Animated 3D fetch tool that renders your distro logo as a spinning bas-relief";
+    homepage = "https://github.com/areofyl/fetch";
+    changelog = "https://github.com/areofyl/fetch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ghastrum ];
+    mainProgram = "fetch";
+    platforms = lib.platforms.linux;
+  };
+})
