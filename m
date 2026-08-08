From: =?utf-8?q?Bartosz_=C5=9Awist?= <bswist@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doasedit: init at 1.0.9
Date: Sat, 08 Aug 2026 16:55:04 +0000
Message-ID: <550534.patch.fa2358c820e6@nixpkgs.nixlore.dev>
In-Reply-To: <550534@nixpkgs.nixlore.dev>
References: <550534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550534/commits/fa2358c820e69f97bd68190398c30e1bd08b6e5e
X-GitHub-Login: b-swist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doasedit/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/do/doasedit/package.nix

diff --git a/pkgs/by-name/do/doasedit/package.nix b/pkgs/by-name/do/doasedit/package.nix
new file mode 100644
index 000000000000..def71d38d5f3
--- /dev/null
+++ b/pkgs/by-name/do/doasedit/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromCodeberg,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnugrep,
+  findutils,
+  diffutils,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doasedit";
+  version = "1.0.9";
+
+  src = fetchFromCodeberg {
+    owner = "TotallyLeGIT";
+    repo = "doasedit";
+    rev = finalAttrs.version;
+    hash = "sha256-gXwAgchcjp+bq9TC0SavmXOkzpJnqTC9InZIREs9fSo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/doasedit \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          gnugrep
+          findutils
+          diffutils
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Edit files as root using an unprivileged editor";
+    mainProgram = "doasedit";
+    homepage = "https://codeberg.org/TotallyLeGIT/doasedit";
+    changelog = "https://codeberg.org/TotallyLeGIT/doasedit/src/tag/${finalAttrs.version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ b-swist ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+})
