From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedoom: init at 0.13.0
Date: Mon, 02 Mar 2026 20:49:51 +0000
Message-ID: <495955.patch.f9164d34af95@nixpkgs.nixlore.dev>
In-Reply-To: <495955@nixpkgs.nixlore.dev>
References: <495955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495955/commits/f9164d34af95c5ae11ba7bd40f1874592de02d02
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedoom/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fr/freedoom/package.nix

diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
new file mode 100644
index 000000000000..3a880084b5a2
--- /dev/null
+++ b/pkgs/by-name/fr/freedoom/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deutex,
+  python3,
+  asciidoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freedoom";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "freedoom";
+    repo = "freedoom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uOLyh/epVxv3/N+6P1glBX1ZkGWzHWGaERYZRSL/3AU=";
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asciidoc
+    deutex
+    (python3.withPackages (ps: with ps; [ pillow ]))
+  ];
+
+  meta = {
+    description = "Freedoom is an entirely free software game based on the Doom engine";
+    homepage = "https://github.com/freedoom/freedoom";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+})
