From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waytator: init at 1.2.4
Date: Fri, 10 Jul 2026 18:05:07 +0000
Message-ID: <540465.patch.af0aeaaabe55@nixpkgs.nixlore.dev>
In-Reply-To: <540465@nixpkgs.nixlore.dev>
References: <540465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540465/commits/af0aeaaabe5529af521f31415f5f654aed5a8a49
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wa/waytator/package.nix

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
new file mode 100644
index 000000000000..8adeca46bb3e
--- /dev/null
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  gtk4,
+  stdenv,
+  meson,
+  ninja,
+  tesseract,
+  pkg-config,
+  libadwaita,
+  makeWrapper,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waytator";
+  version = "1.2.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "faetalize";
+    repo = "waytator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/Tq4fVrgss/v/+ugAueWCx1mbQlsyQ0LE4jRtIhT4qU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/waytator \
+      --prefix PATH : ${lib.makeBinPath [ tesseract ]}
+  '';
+
+  mesonBuildType = "release";
+
+  meta = {
+    homepage = "https://github.com/faetalize/waytator";
+    description = "Screenshot annotator and lightweight image editor";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "waytator";
+    maintainers = with lib.maintainers; [ _74k1 ];
+    platforms = lib.platforms.linux;
+  };
+})
